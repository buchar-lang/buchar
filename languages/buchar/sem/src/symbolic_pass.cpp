// =============================================
// File: languages\buchar\sem\src\symbolic_pass.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/symbolic/symbolic_pass.hpp>

#include <bucle/langs/buchar/symbolic/symbolic_dim.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_integral.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_match.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_ops.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_poly.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_rewrite.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_solve.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_term.hpp>
#include <bucle/langs/buchar/symbolic/symbolic_validate.hpp>

#include <bucle/langs/buchar/sem/json_hooks.hpp>
#include <bucle/langs/buchar/sem/module_path.hpp>
#include <bucle/langs/buchar/sem/package.hpp>

#include <bucle/compiler/backend/runtime/libm.hpp>
#include <bucle/compiler/frontend/ast/ast_kernel.hpp>
#include <bucle/compiler/frontend/ast/ast_node_factory.hpp>
#include <bucle/compiler/frontend/lang/provider_registry.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/sem/helpers.hpp>
#include <bucle/compiler/sem/passes/registry.hpp>

#include <algorithm>
#include <cctype>
#include <charconv>
#include <chrono>
#include <cmath>
#include <cstdint>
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
#include <tuple>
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

// A structural copy of an arbitrary subtree.
//
// Written as a COPY rather than a detach because the AST kernel has no way to
// take a child out of its parent and keep it alive: `setField` moves the new
// child in and frees the old one, and `getField` yields a raw pointer the field
// still owns. Relocating a subtree would therefore need a `takeField` in
// `ast_kernel.hpp` plus a matching descriptor in every generated node — a core
// and generator change, for a job a copy does correctly here.
//
// Sound because the only caller runs at `Stage::Untyped`, before `build_scopes`:
// nothing is resolved yet, so a node carries no scope, symbol or type fact that
// a copy could duplicate or strand. The copy is pure syntax, and the original is
// overwritten immediately afterwards, so the two never coexist in the program.
//
// Scalars round-trip through their generated string accessors, which use
// `std::to_chars` for a double rather than the lossy `std::to_string` path — so
// a copied numeric literal keeps every digit.
std::unique_ptr<BaseASTNode> cloneSubtree(const BaseASTNode& n) {
    auto copy = ASTNodeFactory::createAndSeed(nodeTypePrefix(n) + nodeTypeName(n),
                                              n.getToken(), TokenSeedMode::CopyFull);
    if (!copy) return nullptr;
    for (const auto& f : n.getFieldDescriptors()) {
        if (f.role == FieldRole::Scalar) {
            std::string text;
            if (n.getFieldStr(f.name, text)) copy->setFieldStr(f.name, text);
            continue;
        }
        if (f.role != FieldRole::Child) continue;
        const BaseASTNode* child = nullptr;
        if (!n.getField(f.name, child) || !child) continue;
        auto childCopy = cloneSubtree(*child);
        if (!childCopy) return nullptr;
        copy->setField(f.name, childCopy);
    }
    return copy;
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
    // BUCHAR/3-3: set when this declaration is one target of an
    // `expr {...} = <derive call>;` group. Until the walk reaches that group the
    // target's BODY is null, so a reference standing ABOVE the group has nothing to
    // read; these two let it run the recipe on demand and take its own output.
    const BaseASTNode* groupNode = nullptr;
    std::size_t groupIndex = 0;

    const BaseASTNode* body() const {
        const BaseASTNode* b = nullptr;
        if (declNode) declNode->getField("BODY", b);
        return b;
    }
};

// A `derive` declaration visible to the VM (BUCHAR/3-3). Unlike SymbolicDecl this
// names OUTPUTS as well as formals: the `->` list says which of the body's `expr`
// bindings are exported, and their ORDER is what a group binding matches
// positionally.
//
// The body is read through `declNode` for SymbolicDecl's reason — the rewrite walk
// may replace a binding's own subtree, so a cached pointer would dangle.
struct DeriveDecl {
    const BaseASTNode* declNode = nullptr;
    std::vector<std::string> formals;
    std::vector<std::string> outputs;
    // The scope the `derive` was written in. Its body is resolved there, never
    // where the binding site stands — the same lexical rule SymbolicDecl states,
    // and what makes an imported `derive` safe to inline (Layer 5).
    const DeclScope* scope = nullptr;

    const BaseASTNode* body() const {
        const BaseASTNode* b = nullptr;
        if (declNode) declNode->getField("BODY", b);
        return b;
    }
};

// What a name binds to, as far as the Symbolic VM is concerned. Everything that
// is not a symbolic declaration or a `derive` is `Other` — a value, a parameter, a
// function, a type, a dim, a unit. The VM never needs to tell those apart; it only
// needs to know that the name is *not* a reference to a symbolic expression, so a
// bare occurrence of it is an ordinary captured symbol rather than a splice.
enum class BindingKind { Symbolic, Derive, Module, Other };

struct ModuleBinding {
    std::string moduleName;
    const BaseASTNode* importDecl = nullptr;
    const DeclScope* top = nullptr;
};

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
    std::map<std::string, DeriveDecl> derives;   // BUCHAR/3-3
    std::map<std::string, ModuleBinding> modules;
    std::set<std::string> ambiguous;   // two symbolic declarations in one scope
    // BUCHAR/3-29: the `let`/`var` declaration binding a value name, so an
    // assignment to the name reads the TYPE syntax its declaration wrote, read
    // through the declaration as SymbolicDecl reads its body. A statement splice
    // (BUCHAR/3-2R) copies a declaration only after every later statement of
    // its list has been walked, so no assignment reads one it has replaced.
    std::map<std::string, const BaseASTNode*> valueDecls;
};

// The innermost `derive` bound to `name`, or null. Mirrors lookupSymbolic: an
// ordinary declaration in an inner scope hides an outer `derive`, exactly as name
// resolution would have it.
const DeriveDecl* lookupDerive(const DeclScope* scope, const std::string& name) {
    for (const DeclScope* s = scope; s; s = s->parent) {
        const auto bit = s->bindings.find(name);
        if (bit == s->bindings.end()) continue;
        if (bit->second != BindingKind::Derive) return nullptr;
        const auto dit = s->derives.find(name);
        return (dit != s->derives.end()) ? &dit->second : nullptr;
    }
    return nullptr;
}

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

const ModuleBinding* lookupModule(const DeclScope* scope, const std::string& name) {
    for (const DeclScope* s = scope; s; s = s->parent) {
        const auto bit = s->bindings.find(name);
        if (bit == s->bindings.end()) continue;
        if (bit->second != BindingKind::Module) return nullptr;
        const auto mit = s->modules.find(name);
        return mit != s->modules.end() ? &mit->second : nullptr;
    }
    return nullptr;
}

struct SymbolicCallSite {
    const BaseASTNode* arguments = nullptr;
    const DeclScope* lookupScope = nullptr;
    std::string name;
    std::string renderedName;
};

bool readSymbolicCallSite(const BaseASTNode& node, const DeclScope* scope,
                          SymbolicCallSite& site) {
    const BaseASTNode* callee = nullptr;
    if (isNodeType(node, "CallASTNode")) {
        callee = childOf(node, "CALLEE");
        site.arguments = childOf(node, "ARGS");
    } else if (isNodeType(node, "MemberExprASTNode")
               && scalarOf(node, "bracket_kind") == "()") {
        callee = &node;
        site.arguments = childOf(node, "ARGS");
    } else {
        return false;
    }

    if (!callee) return false;
    if (isNodeType(*callee, "IdentifierASTNode")) {
        site.name = scalarOf(*callee, "name");
        site.renderedName = site.name;
        site.lookupScope = scope;
        return !site.name.empty();
    }
    if (!isNodeType(*callee, "MemberExprASTNode")) return false;

    const BaseASTNode* object = childOf(*callee, "OBJECT");
    if (!object || !isNodeType(*object, "IdentifierASTNode")) return false;
    const std::string alias = scalarOf(*object, "name");
    const ModuleBinding* module = lookupModule(scope, alias);
    if (!module || !module->top) return false;
    site.name = scalarOf(*callee, "member_name");
    site.renderedName = alias + "." + site.name;
    site.lookupScope = module->top;
    return !site.name.empty();
}

// Is `name` bound anywhere on this scope chain, symbolically or ordinarily?
//
// `buildScopeTree` records every declaration in the program before any rewriting
// starts, so this sees a name declared LATER in the same scope too. That is what
// makes it usable as a collision test for a synthesised temporary: a generated
// name must avoid every user name, not merely those written above it.
bool bindingExists(const DeclScope* scope, const std::string& name) {
    for (const DeclScope* s = scope; s; s = s->parent)
        if (s->bindings.count(name) != 0) return true;
    return false;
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

// Which of the two observable moments is evaluating an in-body `@log`.
// Ordinary logs use Declaration; a `derive` replay supplies Replay explicitly.
enum class LogMoment { Declaration, Replay };

struct VM {
    ::bucle::sem::Context& sem;
    Stage stage = Stage::Untyped;
    // The scope tree, owned here and referred to by raw pointer everywhere else;
    // it lives exactly as long as one run of one stage.
    std::vector<std::unique_ptr<DeclScope>> scopePool;
    // Scope-introducing node → the scope it opens, so the rewrite walk can pick
    // the scope back up without rebuilding it.
    std::map<const BaseASTNode*, const DeclScope*> scopeOf;
    // BUCHAR/3-10: one lexical tree per retained module for qualified symbolic
    // lookup. The in-progress set prevents a diagnosed import cycle from
    // recursing again while this read-only view is assembled.
    std::map<std::string, const DeclScope*> moduleTops;
    std::set<std::string> modulesBuilding;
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
    // A replayed log site may emit more than once. `rewrite` applies to that
    // site's first emission to each resolved path; subsequent emissions append.
    // The path belongs in the key because a replay-time `file` expression may
    // resolve differently for different substitutions.
    std::set<std::pair<const BaseASTNode*, std::string>> logRewriteSites;
    // Paths already written by `@snapshot`/`@save` in this compile. Unlike a log
    // sink no handle is kept — a saved file is written once and closed — so this
    // is a set of names rather than a map of streams, and its only job is to
    // catch a second site claiming a path the first one owns.
    std::set<std::string> saveTargets;
    // What `@log[elapsed]` measures from: the moment this stage began, which is
    // the moment symbolic work starts. Steady rather than wall clock — the
    // number is a duration, and must not jump if the system clock is adjusted
    // during a long compile.
    std::chrono::steady_clock::time_point started =
        std::chrono::steady_clock::now();
    // Serial number for synthesised temporaries. Consumed in walk order, and the
    // walk is the same in both compilation modes, so the names a program gets are
    // byte-identical under dynamic and hardcoded lowering (P6) with nothing extra
    // to keep in step.
    std::size_t tempSerial = 0;

    VM(::bucle::sem::Context& s, Stage st)
        : sem(s), stage(st), errorsAtEntry(s.errors.size()) {}

    // BUCHAR/3-3. What a `derive` call produced, keyed on the call node, so one
    // binding site runs the recipe ONCE however many names read its outputs — and
    // so a group target referenced before its group is expanded gets the same
    // answer the expansion will later use. Sound because a call site fixes one
    // argument list, hence one result.
    std::map<const BaseASTNode*, std::vector<TermPtr>> groupMemo;

    // Every diagnostic `error` has recorded, as file, unit, line, column, code
    // and message: the key that makes a replayed repeat recognisable.
    std::set<std::tuple<std::uint32_t, std::uint32_t, std::uint32_t, std::uint32_t,
                        std::string, std::string>> reported;

    DeclScope* newScope(const DeclScope* parent) {
        scopePool.push_back(std::make_unique<DeclScope>());
        scopePool.back()->parent = parent;
        return scopePool.back().get();
    }

    // The scope tree is handed around as `const DeclScope*`, but a group expansion
    // has to repoint the declarations it re-homes. The pool owns every scope, so
    // this is a lookup rather than a cast.
    DeclScope* mutableScope(const DeclScope* s) {
        for (auto& up : scopePool)
            if (up.get() == s) return up.get();
        return nullptr;
    }

    // BUCHAR/3-9: report where the node actually is, including inside an imported
    // module.
    //
    // 3-6B could not. Every caret was rendered against the importing translation
    // unit, so a module position printed a MODULE line number under the
    // IMPORTER'S filename; the workaround was to report at the `import` instead
    // and name the module in the message. 3-9 gave `bucle::lex` a compile-wide
    // file registry, so `SourceLocation::fileId` now identifies the file for the
    // whole run and the printer resolves it. A location is simply honest, and
    // both the module-name prefix and the import-site redirection are gone with
    // the defect that motivated them.
    void error(const BaseASTNode& at, std::string message) {
        error(at, std::string(), std::move(message));
    }
    // As above, with the stable code BUCHAR's diagnostic registry assigns.
    //
    // BUCHAR/3-22: a repeat of a diagnostic already recorded, at the same place
    // with the same code and words, is dropped. A `derive` body is replayed once
    // per binding site, so one fault in it is reached once per site; it is still
    // one fault. The first copy is what `clean()` sees, and nothing else counts.
    void error(const BaseASTNode& at, std::string code, std::string message) {
        const ::bucle::lex::SourceLocation& loc = at.getToken().loc;
        if (!reported.emplace(loc.fileId, loc.unitId, loc.line, loc.column,
                              code, message).second)
            return;
        sem.errors.push_back({ loc, 1, std::move(message), std::move(code) });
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
    // A second declaration of the same name in one scope. Two of the same
    // compile-time kind are genuinely ambiguous and are reported where the name is
    // used. Any other mix settles on the ordinary reading: the VM then leaves the
    // name alone as a captured symbol, and the duplicate declaration itself is
    // ordinary semantics' to report, not the VM's.
    if (kind == it->second &&
        (kind == BindingKind::Symbolic || kind == BindingKind::Derive))
        scope.ambiguous.insert(name);
    else
        it->second = BindingKind::Other;
}

// The scope-introducing node types of the `build_scopes` pass.
bool introducesScope(const BaseASTNode& n) {
    static const char* const kinds[] = {
        "ProgramASTNode", "DefFunctionDeclASTNode", "IfASTNode", "WhileASTNode",
        "UsingDeclASTNode", "RebaseDeclASTNode", "ShowDeclASTNode",
        "MatchASTNode", "CaseItemASTNode", "ForASTNode", "WithASTNode",
        // BUCHAR/3-3: a `derive` opens a scope for the same reason `def` does —
        // its formals and its body's `expr` bindings are its own, and must not
        // leak into the scope that contains the declaration.
        "DeriveDeclASTNode"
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
    if (kind == "ExpressionDeclASTNode") {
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
    } else if (kind == "DeriveDeclASTNode") {
        // BUCHAR/3-3. The name binds in the CONTAINING scope; the formals bind in
        // the scope the declaration itself opens, which is `def`'s split. The
        // body's `expr` bindings need no arm of their own: they are ordinary
        // ExpressionDeclASTNodes sitting inside that inner scope, so the arm above
        // already registers them there, nullary, and lexically private.
        const std::string name = declaredName(node);
        if (!name.empty() && childOf(node, "BODY")) {
            DeriveDecl decl;
            decl.declNode = &node;
            decl.scope = &scope;
            for (const BaseASTNode* f = childOf(node, "FORMALS"); f; f = childOf(*f, "NEXT"))
                decl.formals.push_back(scalarOf(*f, "name"));
            decl.outputs = declaredNameList(node, "OUTPUTS");
            bindName(scope, name, BindingKind::Derive);
            scope.derives.emplace(name, std::move(decl));   // first wins; see bindName
        }
    } else if (kind == "ExpressionGroupDeclASTNode") {
        // BUCHAR/3-3. One node declaring several symbolic names, as
        // GroupedValueDeclASTNode declares several ordinary ones. Each target is
        // itself an ExpressionDeclASTNode, so it can be registered directly and
        // `body()` reads through it — which is null until the group is expanded,
        // and is exactly why the expansion must repoint declNode when it splices
        // COPIES of these targets out of the group.
        std::size_t index = 0;
        for (const BaseASTNode* link = childOf(node, "TARGETS"); link;
             link = childOf(*link, "NEXT"), ++index) {
            const BaseASTNode* target = childOf(*link, "ITEM");
            if (!target) continue;
            const std::string name = declaredName(*target);
            if (name.empty()) continue;
            SymbolicDecl decl;
            decl.declNode = target;
            decl.scope = &scope;
            decl.groupNode = &node;
            decl.groupIndex = index;
            for (const BaseASTNode* f = childOf(*target, "FORMALS"); f; f = childOf(*f, "NEXT"))
                decl.formals.push_back(scalarOf(*f, "name"));
            bindName(scope, name, BindingKind::Symbolic);
            scope.symbolic.emplace(name, std::move(decl));
        }
    } else if (kind == "LetValueDeclASTNode" || kind == "VarValueDeclASTNode" ||
               kind == "DefFunctionDeclASTNode" || kind == "TypeDeclASTNode") {
        bindName(scope, declaredName(node), BindingKind::Other);
        if (kind == "LetValueDeclASTNode" || kind == "VarValueDeclASTNode")
            scope.valueDecls.emplace(declaredName(node), &node);   // first wins
    } else if (kind == "DefParamASTNode") {
        bindName(*inner, declaredName(node), BindingKind::Other);
    } else if (kind == "ForASTNode") {
        bindName(*inner, declaredName(node), BindingKind::Other);
    } else if (kind == "FormalParamASTNode" || kind == "DimDeclASTNode" ||
               kind == "UnitDeclASTNode" || kind == "PrefixDeclASTNode") {
        bindName(scope, scalarOf(node, "name"), BindingKind::Other);
    } else if (kind == "GroupedValueDeclASTNode" || kind == "TupleUnpackASTNode") {
        const char* field = (kind == "GroupedValueDeclASTNode") ? "NAMES" : "TARGETS";
        for (const auto& name : declaredNameList(node, field)) {
            bindName(scope, name, BindingKind::Other);
            if (kind == "GroupedValueDeclASTNode")
                scope.valueDecls.emplace(name, &node);   // one TYPE for every name
        }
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

struct LocalHelper;

struct Env {
    // Formal → argument term, for a symbolic call `f(a, b)` being inlined.
    std::map<std::string, TermPtr> subst;
    // BUCHAR/3-23 (DG-3-23-A): a `derive` body's bindings, which `subst` holds
    // beside the formals and cannot tell apart from them. `bodyLocals` names the
    // formal-less ones, so applying one is refused at the call; `helpers` holds
    // the ones declared with formals, which are applied rather than read. The
    // three name sets are kept disjoint: a later binding of a name replaces the
    // earlier one whatever its kind, and a helper's formal shadows all three.
    std::set<std::string> bodyLocals;
    std::map<std::string, std::shared_ptr<const LocalHelper>> helpers;
    // Helpers currently being applied, by declaration node rather than by name:
    // `inlining` holds top-level declaration names, which a helper may share.
    std::vector<const BaseASTNode*> helperInlining;
    // Declaration names currently being inlined, so a self-referential symbolic
    // declaration is reported instead of recursing forever.
    std::vector<std::string> inlining;
    // Where the expression being read stands, for resolving its free names.
    const DeclScope* scope = nullptr;
    // The symbolic declaration whose body the expression being read belongs to,
    // or null at top level. `@snapshot` needs it: an operator standing inside
    // `let f(x) = @snapshot[...](...)` is saving `f`, and the formals to record
    // are `f`'s. Nothing else can supply them — the term algebra cannot tell a
    // formal from a captured constant, by construction.
    const BaseASTNode* enclosingDecl = nullptr;
    // BUCHAR/3-8: an `@log` in a `derive` body defaults to replay, while every
    // ordinary log keeps its established declaration-time meaning. These two
    // fields make that context explicit without changing any other operator.
    bool insideDerive = false;
    LogMoment logMoment = LogMoment::Declaration;
    // BUCHAR/3-5: the operator whose compile-time TEXT slot is being read
    // (`log`, `save`, `snapshot`), or empty everywhere else.
    //
    // It carries no rule -- joining is joining wherever it happens. It carries
    // only the WORDING, which is the same split `requireAlgebraic` makes: a
    // reader who wrote `@log("x: " + n)` is owed a message about `@log`, and a
    // reader who wrote `expr s = "x: " + n;` is owed one about the join. One
    // rule, said twice, rather than two rules that can drift apart.
    std::string textSite;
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

// BUCHAR/3-23 (DG-3-23-A): `expr at(s) = y * s - U;` inside a `derive` body, a
// helper private to the recipe. It closes over the frame as it stood where it
// was written, so its body reads the recipe's formals and every earlier binding
// and nothing later. Applying it re-reads that body with its own formals bound
// on top, which is `inlineDeclaration`'s rule; substituting into a term already
// built would let a symbol in the caller's arguments be captured.
struct LocalHelper {
    const BaseASTNode* declNode = nullptr;
    std::vector<std::string> formals;
    Env frame;
};

TermPtr termFromAst(const BaseASTNode& n, VM& C, Env& env, Position pos);

// One operand of a `+` that has a compile-time string on the other side
// (BUCHAR/3-5). Appends its text to `out`, or reports why it has none.
//
// The auto-stringification of a numeric operand is DG-5-O's runtime rule read at
// compile time, and it is what `readCompileTimeText` did before this replaced
// it: `"model_" + 3` is "model_3", not a type error. The reading is widened in
// exactly one way -- the operand is simplified first, so `"m" + (2 * 3)` is
// "m6" where the ad-hoc reader accepted only a literal. That is a consequence of
// having an algebra rather than a special case in it.
//
// What is NOT accepted is the whole point of the sort: a symbol that is still
// free has no text, and guessing one would be inventing a name. Under option (a)
// of DG-3-Z a string is folded where it is written or it is a diagnostic; there
// is no deferred concatenation to fall back on, which is precisely why the
// non-commutative `Concat` node the canonical form would reorder never exists.
bool appendCompileTimeText(const BaseASTNode& at, const TermPtr& t, VM& C,
                           const Env& env, std::string& out) {
    if (isStr(t)) {
        out += t->name;
        return true;
    }
    const TermPtr folded = simplify(t);
    if (isNum(folded)) {
        out += numText(folded->number);
        return true;
    }
    // Inside a text slot the message names that operator and the node kind that
    // has no compile-time value, which is the wording those sites have always
    // used and the one their goldens record. Outside one there is no operator to
    // name, so the message is about the join itself.
    if (!env.textSite.empty()) {
        // Named by its source spelling where it has one: the node's kind is a
        // compiler class name, which no program writes.
        std::string what = "This operand";
        if (isNodeType(at, "IdentifierASTNode")) {
            std::string name;
            at.getFieldStr("name", name);
            if (!name.empty()) what = "'" + name + "'";
        }
        C.error(at, "B0096", "'@" + env.textSite + "' needs text it can read while "
                    "compiling: a string, a number, or those joined with '+' (a "
                    "nested '@text(...)' has already become a string by then). "
                    + what + " is not available at compile time");
        return false;
    }
    C.error(at, "B0096", "'" + renderText(t) + "' cannot be joined to a compile-time "
                "string: beside a string, '+' joins text, and only a string or a "
                "value already known while compiling has any. A formal is bound "
                "to a value only where the expression is applied to one, so join "
                "the string where the value is known rather than where it is "
                "still free");
    return false;
}
TermPtr evaluateToTerm(const BaseASTNode& symNode, VM& C, Env& env);
Eval evaluateResult(const BaseASTNode& symNode, VM& C, Env& env, VMResult& out);
TermPtr runDerive(const BaseASTNode& at, const std::string& name,
                  const DeriveDecl& decl, const std::vector<TermPtr>& args,
                  VM& C, Env& env);
std::vector<TermPtr> runDeriveOutputs(const BaseASTNode& at, const std::string& name,
                                      const DeriveDecl& decl,
                                      const std::vector<TermPtr>& args,
                                      VM& C, Env& env);
const DeriveDecl* calleeIsDerive(const BaseASTNode& node, const DeclScope* scope);
std::vector<TermPtr> expandDeriveCallToTerms(const BaseASTNode& call,
                                            const DeriveDecl& decl, VM& C,
                                            const DeclScope* scope,
                                            const BaseASTNode* enclosingDecl);

// Inline a symbolic declaration's body. `applied` distinguishes the two forms
// that reach here: a call `f(a, b)`, whose arguments must match the formals
// exactly, and a bare reference, which supplies none and leaves them free.
TermPtr inlineDeclaration(const BaseASTNode& at, const std::string& name,
                          const SymbolicDecl& decl, const std::vector<TermPtr>& args,
                          bool applied, VM& C, Env& env) {
    if (std::find(env.inlining.begin(), env.inlining.end(), name) != env.inlining.end()) {
        C.error(at, "B0092", "symbolic expression '" + name +
                    "' is defined in terms of itself; the compiler cannot "
                    "expand it at compile time");
        return nullptr;
    }
    if (applied && args.size() != decl.formals.size()) {
        C.error(at, "B0056", "symbolic expression '" + name + "' expects " +
                    std::to_string(decl.formals.size()) + " argument(s), got " +
                    std::to_string(args.size()));
        return nullptr;
    }

    // Read the body now rather than from a cache: the rewrite walk may already
    // have replaced it with the ordinary AST its operator evaluated to.
    const BaseASTNode* body = decl.body();

    // BUCHAR/3-3: a group target referenced ABOVE its own group. Its BODY is still
    // null — the walk has not reached the group yet — so run the recipe on demand
    // and take this target's output. The result is memoised on the call node, so the
    // expansion that follows reuses this very answer instead of running a second
    // time, and declaration order stays irrelevant exactly as it is for a nested `@`.
    if (!body && decl.groupNode) {
        const BaseASTNode* callNode = childOf(*decl.groupNode, "BODY");
        const DeriveDecl* dv = callNode ? calleeIsDerive(*callNode, decl.scope) : nullptr;
        if (!dv) return nullptr;
        const std::vector<TermPtr> outs =
            expandDeriveCallToTerms(*callNode, *dv, C, decl.scope, decl.declNode);
        if (decl.groupIndex >= outs.size()) return nullptr;
        // The output is expressed in the target's own formals as free symbols, so
        // binding them is substitution rather than re-evaluation.
        std::map<std::string, TermPtr> bindings;
        for (std::size_t i = 0; i < args.size() && i < decl.formals.size(); ++i)
            bindings.emplace(decl.formals[i], args[i]);
        return substituteSymbols(outs[decl.groupIndex], bindings);
    }
    if (!body) return nullptr;

    Env inner;
    inner.inlining = env.inlining;
    inner.inlining.push_back(name);
    // The body is resolved where it was written, not where the reference stands.
    inner.scope = decl.scope;
    // ... and a `@snapshot` inside that body is saving *this* declaration, for
    // the same reason: the body means what it meant where it was written.
    inner.enclosingDecl = decl.declNode;
    for (std::size_t i = 0; i < args.size(); ++i)
        inner.subst.emplace(decl.formals[i], args[i]);

    return termFromAst(*body, C, inner, Position::Value);
}

// Forget whatever `name` is bound to in a replay frame, of any of its kinds.
void unbindName(Env& env, const std::string& name) {
    env.subst.erase(name);
    env.bodyLocals.erase(name);
    env.helpers.erase(name);
}

// BUCHAR/3-23 (DG-3-23-A): apply a recipe-local helper, or read it whole as a
// symbolic operator's operand. The same two forms `inlineDeclaration` serves, with
// the same diagnostics, so a helper behaves as a top-level `expr` does apart from
// where it is visible and what its body can read.
TermPtr applyLocalHelper(const BaseASTNode& at, const std::string& name,
                         const std::shared_ptr<const LocalHelper>& helper,
                         const std::vector<TermPtr>& args, bool applied,
                         VM& C, Env& env) {
    if (std::find(env.helperInlining.begin(), env.helperInlining.end(),
                  helper->declNode) != env.helperInlining.end()) {
        C.error(at, "B0092", "symbolic expression '" + name +
                    "' is defined in terms of itself; the compiler cannot "
                    "expand it at compile time");
        return nullptr;
    }
    if (applied && args.size() != helper->formals.size()) {
        C.error(at, "B0056", "symbolic expression '" + name + "' expects " +
                    std::to_string(helper->formals.size()) + " argument(s), got " +
                    std::to_string(args.size()));
        return nullptr;
    }
    const BaseASTNode* body = childOf(*helper->declNode, "BODY");
    if (!body) return nullptr;

    // The frame it was written in, plus itself, so a self-reference reaches the
    // cycle check above instead of resolving past the recipe. Its formals are
    // bound last and shadow everything, the helper's own name included.
    Env inner = helper->frame;
    inner.inlining = env.inlining;
    inner.helperInlining = env.helperInlining;
    inner.helperInlining.push_back(helper->declNode);
    inner.enclosingDecl = helper->declNode;
    unbindName(inner, name);
    inner.helpers[name] = helper;
    for (std::size_t i = 0; i < helper->formals.size(); ++i) {
        unbindName(inner, helper->formals[i]);
        if (applied) inner.subst[helper->formals[i]] = args[i];
    }
    return termFromAst(*body, C, inner, Position::Value);
}

// ── `derive`: replaying a compile-time recipe (BUCHAR/3-3) ───────────────────
//
// The fourth vertex of the termFromAst / evaluateToTerm / inlineDeclaration
// triangle, and a generalisation of `inlineDeclaration` from ONE expression to a
// list of `expr` bindings whose exported subset the declaration names.
//
// Everything that makes it work is already here: `Env::subst` is a name→term map,
// so binding formals and accumulating body locals are the same operation;
// `Env::scope` gives the lexical rule (the body means what it meant where it was
// written); and `Env::inlining` is the cycle guard. Repetition is therefore
// re-entrancy, exactly as it is for a nested `@` — a `derive` may call a `derive`,
// and each binding site replays the recipe with its own arguments.
//
// Returns one term for a single output and a `Listing` for several, which is why
// no new VMResult alternative exists: a listing IS the multi-output result
// (DG-5-J J2, on DG-3-P's "a listing is a shape of expr").
TermPtr runDerive(const BaseASTNode& at, const std::string& name,
                  const DeriveDecl& decl, const std::vector<TermPtr>& args,
                  VM& C, Env& env) {
    std::vector<TermPtr> outs = runDeriveOutputs(at, name, decl, args, C, env);
    if (outs.empty()) return nullptr;
    return (outs.size() == 1) ? outs.front() : makeListing(std::move(outs));
}

// BUCHAR/3-23 (DG-3-23-A): what a `derive` body may declare, checked from its
// text alone so a recipe no binding site replays is checked too. The walk calls it
// at the declaration and the replay calls it again before refusing an output;
// `VM::error` keeps one copy of each message, so each fault is reported once.
//
// Two rules. A group target in a body has no formals: it is an expression in the
// recipe's own formals, which it inherits as a single formal-less binding does.
// And an output is never a helper: a binding site receives expressions in the
// recipe's formals, and has nothing to bind a helper's own formals to.
bool checkDeriveBodyShape(const BaseASTNode& deriveNode, VM& C) {
    bool ok = true;
    // name -> the helper declaration currently bound to it; a later binding of
    // the same name, of either kind, replaces it, as the replay's fold does.
    std::map<std::string, const BaseASTNode*> helpers;
    for (const BaseASTNode* link = childOf(deriveNode, "BODY"); link;
         link = childOf(*link, "NEXT")) {
        const BaseASTNode* item = childOf(*link, "ITEM");
        if (!item) continue;
        if (isNodeType(*item, "ExpressionDeclASTNode")) {
            const std::string local = declaredName(*item);
            if (childOf(*item, "FORMALS")) helpers[local] = item;
            else helpers.erase(local);
            continue;
        }
        if (!isNodeType(*item, "ExpressionGroupDeclASTNode")) continue;
        for (const BaseASTNode* t = childOf(*item, "TARGETS"); t; t = childOf(*t, "NEXT")) {
            const BaseASTNode* target = childOf(*t, "ITEM");
            if (!target) continue;
            const std::string local = declaredName(*target);
            helpers.erase(local);
            const BaseASTNode* formals = childOf(*target, "FORMALS");
            if (!formals) continue;
            ok = false;
            C.error(*formals, "'" + local + "' is a target of a group binding inside "
                              "a 'derive' body, so it takes no formals: it is an "
                              "expression in the recipe's own formals. Write '" +
                              local + "', not '" + local + "(...)'");
        }
    }

    const std::string recipe = declaredName(deriveNode);
    for (const BaseASTNode* o = childOf(deriveNode, "OUTPUTS"); o; o = childOf(*o, "NEXT")) {
        const BaseASTNode* out = childOf(*o, "ITEM");
        if (!out) continue;
        const std::string name = scalarOf(*out, "name");
        const auto hit = helpers.find(name);
        if (hit == helpers.end()) continue;
        std::size_t arity = 0;
        for (const BaseASTNode* f = childOf(*hit->second, "FORMALS"); f; f = childOf(*f, "NEXT"))
            ++arity;
        ok = false;
        C.error(*out, "'" + name + "' is declared with " + std::to_string(arity) +
                      " formal(s), so it cannot be an output of '" + recipe + "': an "
                      "output is an expression in the recipe's own formals, and a "
                      "binding site has nothing to bind '" + name + "''s formals to. "
                      "Export a binding that applies it");
    }
    return ok;
}

// Bind a body item's name to its term, replacing whatever the name meant before.
void bindBodyLocal(Env& frame, std::map<std::string, TermPtr>& produced,
                   const std::string& name, const TermPtr& term) {
    unbindName(frame, name);
    frame.subst[name] = term;
    frame.bodyLocals.insert(name);
    produced[name] = term;
}

// BUCHAR/3-24: a body group's targets and the recipe it calls, read once for the
// replay and for the `@dimcheck` fold, so both refuse a group in the same words
// at the same place and `VM::error` keeps one copy. Null with no diagnostic is a
// group with nothing to bind.
const DeriveDecl* readBodyGroup(const BaseASTNode& group, const DeclScope* scope, VM& C,
                                std::vector<const BaseASTNode*>& targets,
                                SymbolicCallSite& callSite) {
    const BaseASTNode* callNode = childOf(group, "BODY");
    if (!callNode) return nullptr;

    for (const BaseASTNode* link = childOf(group, "TARGETS"); link;
         link = childOf(*link, "NEXT"))
        if (const BaseASTNode* t = childOf(*link, "ITEM")) targets.push_back(t);
    if (targets.empty()) return nullptr;

    const DeriveDecl* callee = nullptr;
    if (readSymbolicCallSite(*callNode, scope, callSite))
        callee = lookupDerive(callSite.lookupScope, callSite.name);
    if (!callee) {
        C.error(*callNode, "a group binding 'expr {...} = ...' takes a 'derive' "
                           "call on the right: only a derive produces several "
                           "expressions at once");
        return nullptr;
    }
    if (callee->outputs.size() != targets.size()) {
        C.error(group, "B0078", "this binding names " + std::to_string(targets.size()) +
                       " target(s) but the 'derive' produces " +
                       std::to_string(callee->outputs.size()) +
                       "; the two must match one for one, in order");
        return nullptr;
    }
    return callee;
}

// BUCHAR/3-22 (DG-3-22-A): `expr {a(..), b(..)} = Other(...);` as a body item, a
// recipe destructuring another's outputs into its own locals.
//
// Nothing is spliced, because nothing leaves the recipe: the callee replays in
// this frame, so its arguments see every earlier binding and the frame's
// `inlining` stack still catches a cycle, and each target then enters `subst`
// exactly as a single binding does. A target has no formals (BUCHAR/3-23):
// `checkDeriveBodyShape` refuses them where they are written. Outputs come from
// `runDeriveOutputs`, one term each, so an `Undefined` one stays one output and
// is reported only where a binding site materialises it (BUCHAR/3-21).
bool bindBodyGroup(const BaseASTNode& group, VM& C, Env& frame,
                   std::map<std::string, TermPtr>& produced) {
    std::vector<const BaseASTNode*> targets;
    SymbolicCallSite callSite;
    const DeriveDecl* callee = readBodyGroup(group, frame.scope, C, targets, callSite);
    if (!callee) return false;
    const BaseASTNode* callNode = childOf(group, "BODY");

    std::vector<TermPtr> args;
    for (const BaseASTNode* a = callSite.arguments; a; a = childOf(*a, "NEXT")) {
        const BaseASTNode* value = childOf(*a, "VALUE");
        if (!value) continue;
        if (childOf(*a, "NAME")) {
            C.error(*callNode, "'" + callSite.name + "' takes positional arguments; "
                               "a 'derive' binds its formals by position, not by name");
            return false;
        }
        const TermPtr t = termFromAst(*value, C, frame, Position::Value);
        if (!t) return false;
        args.push_back(t);
    }

    const std::vector<TermPtr> outs =
        runDeriveOutputs(*callNode, callSite.name, *callee, args, C, frame);
    if (outs.size() != targets.size()) return false;
    for (std::size_t i = 0; i < targets.size(); ++i) {
        const std::string local = declaredName(*targets[i]);
        if (local.empty()) continue;
        bindBodyLocal(frame, produced, local, outs[i]);
    }
    return true;
}

// The replay itself: one term per name in the `->` list, in that order. Empty
// means a diagnostic was recorded.
//
// BUCHAR/3-21: a binding site reads THIS, never `runDerive`'s listing. An
// `Undefined` output is absorbing (DG-3-AC), so `makeListing` collapses the whole
// listing to one `Undefined` term, and a group counting that listing saw one
// output where the header names several.
std::vector<TermPtr> runDeriveOutputs(const BaseASTNode& at, const std::string& name,
                                      const DeriveDecl& decl,
                                      const std::vector<TermPtr>& args,
                                      VM& C, Env& env) {
    if (std::find(env.inlining.begin(), env.inlining.end(), name) != env.inlining.end()) {
        C.error(at, "B0092", "'" + name + "' is defined in terms of itself; the compiler "
                    "cannot expand it at compile time");
        return {};
    }
    if (args.size() != decl.formals.size()) {
        C.error(at, "B0056", "'" + name + "' expects " + std::to_string(decl.formals.size()) +
                    " argument(s), got " + std::to_string(args.size()));
        return {};
    }
    if (decl.outputs.empty()) return {};   // grammar requires at least one

    // The frame. Resolved in the scope the `derive` was WRITTEN in, not where this
    // binding site stands — the rule inlineDeclaration states, and what keeps a
    // binding site's names from capturing the recipe's free symbols.
    Env frame;
    frame.inlining = env.inlining;
    frame.inlining.push_back(name);
    frame.scope = decl.scope;
    frame.insideDerive = true;
    frame.logMoment = LogMoment::Replay;
    for (std::size_t i = 0; i < args.size(); ++i)
        frame.subst.emplace(decl.formals[i], args[i]);

    // Fold the binding list. Each `expr n = e;` is evaluated against the frame as
    // it stands, so a later binding sees every earlier one — which is the whole
    // reason a `derive` can express an algorithm rather than one expression.
    std::map<std::string, TermPtr> produced;
    for (const BaseASTNode* link = decl.body(); link; link = childOf(*link, "NEXT")) {
        const BaseASTNode* item = childOf(*link, "ITEM");
        if (!item) continue;
        // Body effects bind nothing. Declaration-time effects have already run
        // (or will run later when a forward call reaches this recipe first), but
        // `@log` may instead belong to replay. Evaluate that one in the current
        // frame, after every binding above it has populated `subst`; the call
        // node memo ensures one recipe invocation emits only once even when a
        // group reads several outputs.
        if (isNodeType(*item, "SymbolicASTNode")) {
            if (scalarOf(*item, "operation_name") == "log") {
                VMResult result;
                if (evaluateResult(*item, C, frame, result) != Eval::Ok)
                    return {};
            }
            continue;
        }
        if (isNodeType(*item, "ExpressionGroupDeclASTNode")) {
            frame.enclosingDecl = item;
            if (!bindBodyGroup(*item, C, frame, produced)) return {};
            continue;
        }
        if (!isNodeType(*item, "ExpressionDeclASTNode")) continue;   // no other item parses
        const std::string local = declaredName(*item);
        const BaseASTNode* value = childOf(*item, "BODY");
        if (local.empty() || !value) continue;
        // BUCHAR/3-23: a binding with formals is a helper. Nothing is evaluated
        // here; the frame as it stands is what its body will read when applied.
        if (childOf(*item, "FORMALS")) {
            auto helper = std::make_shared<LocalHelper>();
            helper->declNode = item;
            for (const BaseASTNode* f = childOf(*item, "FORMALS"); f; f = childOf(*f, "NEXT"))
                helper->formals.push_back(scalarOf(*f, "name"));
            unbindName(frame, local);
            produced.erase(local);
            helper->frame = frame;
            frame.helpers[local] = std::move(helper);
            continue;
        }
        frame.enclosingDecl = item;
        const TermPtr t = termFromAst(*value, C, frame, Position::Value);
        if (!t) return {};
        bindBodyLocal(frame, produced, local, t);
    }

    // Export the named subset, in `->` order: that order is what a group binding
    // matches positionally.
    std::vector<TermPtr> outs;
    outs.reserve(decl.outputs.size());
    for (const std::string& out : decl.outputs) {
        if (frame.helpers.count(out)) {
            checkDeriveBodyShape(*decl.declNode, C);
            return {};
        }
        const auto it = produced.find(out);
        if (it == produced.end()) {
            C.error(at, "'" + name + "' names '" + out + "' as an output, but its "
                        "body binds no expression by that name");
            return {};
        }
        outs.push_back(it->second);
    }
    return outs;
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
                "' is declared more than once in the same scope; the compiler "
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
        // BUCHAR/3-17 (DG-3-17-A). An integer lexeme is read from its text, as
        // ordinary code reads it, and never through `value`: a double holds an
        // integer exactly only to 2^53, so `9007199254740993` would reach the
        // VM as its neighbour and an `@` result would disagree with the same
        // expression outside `@`. A real spelling stays the double it denotes.
        const ::bucle::sem::helpers::NumberLexeme lexeme =
            ::bucle::sem::helpers::readNumberLexeme(scalarOf(n, "text"));
        if (lexeme.status == ::bucle::sem::helpers::NumberLexeme::Status::Exact
            && !lexeme.realSpelling)
            return makeReal(integerReal(lexeme.value));
        double v = 0.0;
        n.getField("value", v);
        return makeNum(v);
    }

    // BUCHAR/3-5. `text` is the DECODED content, without the source quotes,
    // which is the same shape `makeStringNode` writes back -- so a string makes
    // the round trip through the algebra unchanged.
    if (kind == "StringLiteralASTNode")
        return makeStr(scalarOf(n, "text"));

    // A boolean literal has no term sort of its own, and this phase does not add
    // one: BUCHAR's Symbolic VM computes over numbers, symbols and now text, and
    // there is no `@` operator that decides anything on a boolean. What a
    // boolean HAS at compile time is its spelling, which is exactly how the three
    // text sites already read it -- `@log("exact = " + true)` prints
    // `exact = true`. Representing that as text keeps those sites working with
    // no evaluator of their own, which is what retiring the ad-hoc one means.
    //
    // The consequence, stated rather than hidden: `@length(true)` is 4. That is
    // the honest answer for a kind whose only compile-time content is its text,
    // and the alternative -- a Bool sort with no operator to use it -- would be
    // a kind added for the sake of refusing things.
    if (kind == "BoolLiteralASTNode")
        return makeStr(scalarOf(n, "text"));

    if (kind == "IdentifierASTNode") {
        const std::string name = scalarOf(n, "name");
        const auto sit = env.subst.find(name);
        if (sit != env.subst.end()) return sit->second;

        // BUCHAR/3-23: a recipe-local helper, under the rule below for a
        // declaration with formals.
        const auto hit = env.helpers.find(name);
        if (hit != env.helpers.end()) {
            if (pos != Position::Reference) {
                const std::string arity = std::to_string(hit->second->formals.size());
                C.error(n, "B0093", "'" + name + "' is a symbolic expression declared with " +
                           arity + " formal(s), so it cannot stand here as a plain "
                           "symbol: write '" + name + "(...)' with " + arity +
                           " argument(s), or reference it as the whole operand of a "
                           "symbolic operator");
                return nullptr;
            }
            return applyLocalHelper(n, name, hit->second, {}, /*applied=*/false, C, env);
        }

        const SymbolicDecl* decl = nullptr;
        if (!resolveDeclaration(n, name, C, env, decl)) return nullptr;
        if (decl) {
            // A formal-less `expr` is a compile-time CONSTANT, so no position has
            // anything to refuse (BUCHAR/3-4). The rule below exists because a
            // bare reference leaves formals free under their declared names and
            // the use site would then depend on the callee's spelling — with no
            // formals there is nothing to leave free, `k` and `k()` denote the
            // same term, and the refusal degenerated into advice to "write
            // 'k(...)' with 0 argument(s)". Matches the ordinary-position rule in
            // expandBareSymbolicReference, so one spelling is not accepted in one
            // half of the language and rejected in the other.
            if (decl->formals.empty())
                return inlineDeclaration(n, name, *decl, {}, /*applied=*/true, C, env);
            if (pos != Position::Reference) {
                const std::string arity = std::to_string(decl->formals.size());
                C.error(n, "B0093", "'" + name + "' is a symbolic expression declared with " +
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

    // `r[i]`, `r[i, j]` — selection from a listing (BUCHAR/3-2P follow-up).
    //
    // WHY THIS IS NOT SUGAR FOR `@part`, even though it means the same thing.
    // A `@part(...)` is a SymbolicASTNode, so the rewrite walk evaluates it
    // where it stands — and inside an `expr` body that is at DECLARATION time,
    // when the formals are still free symbols. `expr pe(r) = g * @part(r, 2);`
    // therefore fails: `r` is not a listing yet and never will be at that point.
    //
    // A subscript is an ordinary node the walk does not evaluate, so the body is
    // left alone until a reference inlines it — and `inlineDeclaration` binds
    // the formals *before* re-reading the body, so by the time this arm runs `r`
    // IS the listing that was passed. That timing difference is the whole reason
    // the surface exists: it is what lets a symbolic procedure be written over a
    // vector argument without naming an operator at every component.
    //
    //     expr rv(x, y, z) = {x, y, z};
    //     expr pe(r)       = g * r[2];
    //     pe(rv(a, b, c))              # g * c
    //
    // Indices are applied left to right, so `j[1, 0]` descends into a nested
    // listing exactly as `@part(j, 1, 0)` does.
    if (kind == "MemberExprASTNode" && scalarOf(n, "bracket_kind").empty()) {
        const BaseASTNode* object = childOf(n, "OBJECT");
        if (object && isNodeType(*object, "IdentifierASTNode")) {
            const std::string alias = scalarOf(*object, "name");
            const ModuleBinding* module = lookupModule(env.scope, alias);
            const std::string name = scalarOf(n, "member_name");
            if (module && module->top && !name.empty()) {
                Env lookupEnv = env;
                lookupEnv.scope = module->top;
                const SymbolicDecl* decl = nullptr;
                if (!resolveDeclaration(n, name, C, lookupEnv, decl)) return nullptr;
                if (decl) {
                    if (decl->formals.empty())
                        return inlineDeclaration(
                            n, name, *decl, {}, /*applied=*/true, C, env);
                    if (pos != Position::Reference) {
                        const std::string arity = std::to_string(decl->formals.size());
                        C.error(n, "'" + alias + "." + name
                            + "' is a symbolic expression declared with " + arity
                            + " formal(s), so it cannot stand here as a plain symbol");
                        return nullptr;
                    }
                    return inlineDeclaration(
                        n, name, *decl, {}, /*applied=*/false, C, env);
                }
                return makeSym(alias + "." + name);
            }
        }
    }

    if (kind == "SubscriptASTNode") {
        const BaseASTNode* object = childOf(n, "OBJECT");
        if (!object) return nullptr;
        TermPtr current = termFromAst(*object, C, env, Position::Value);
        if (!current) return nullptr;

        for (const BaseASTNode* s = childOf(n, "INDICES"); s; s = childOf(*s, "NEXT")) {
            const BaseASTNode* item = childOf(*s, "ITEM");
            if (!item) continue;

            if (!isListing(current)) {
                // Two different mistakes, and they deserve different repairs. An
                // unbound formal is the one a reader will actually hit — the
                // declaration is fine and the *use* is what has to supply a
                // listing — so it says so rather than claiming the subscript is
                // wrong.
                if (current->kind == TermKind::Sym) {
                    // A formal and a runtime variable are deliberately
                    // indistinguishable at this stage — both are plain symbols —
                    // so the message must not assert which one this is. It names
                    // the two ways a reader can arrive here instead.
                    C.error(n, "B0094", "cannot index '" + current->name + "': inside a "
                               "symbolic expression '" + current->name +
                               "[i]' selects an element of a listing, and '" +
                               current->name + "' is a plain symbol here. A "
                               "formal is bound to a listing only where the "
                               "expression is applied to one; a runtime array's "
                               "elements do not exist at compile time");
                } else {
                    C.error(n, "B0094", "'" + renderText(current) + "' is a single "
                               "expression, not a listing, so it cannot be "
                               "indexed");
                }
                return nullptr;
            }

            const TermPtr raw = termFromAst(*item, C, env, Position::Value);
            if (!raw) return nullptr;
            const TermPtr folded = simplify(raw);
            if (!isNum(folded) || folded->number < 0.0 ||
                std::floor(folded->number) != folded->number) {
                C.error(n, "B0094", "a listing index must be a non-negative compile-time "
                           "whole number, but '" + renderText(folded) +
                           "' is not one");
                return nullptr;
            }
            const std::size_t index = static_cast<std::size_t>(folded->number);
            if (index >= current->args.size()) {
                C.error(n, "B0094", "listing index " + numText(folded->number) +
                           " is out of range: the listing has " +
                           std::to_string(current->args.size()) +
                           " element(s), so the last index is " +
                           std::to_string(current->args.empty()
                                              ? 0 : current->args.size() - 1));
                return nullptr;
            }
            current = current->args[index];
        }
        return current;
    }

    if (kind == "ListingLiteralASTNode") {
        // `{}` is a listing of length zero, not an error: it is what an
        // unpopulated system of equations looks like before a @table fills it,
        // and `@length({})` answering 0 is more useful than a diagnostic.
        std::vector<TermPtr> elements;
        for (const BaseASTNode* e = childOf(n, "ELEMENTS"); e; e = childOf(*e, "NEXT")) {
            const BaseASTNode* item = childOf(*e, "ITEM");
            if (!item) continue;
            const TermPtr t = termFromAst(*item, C, env, Position::Value);
            if (!t) return nullptr;
            elements.push_back(t);
        }
        return makeListing(std::move(elements));
    }

    if (kind == "BinaryOpASTNode") {
        const BaseASTNode* lhs = childOf(n, "LHS");
        const BaseASTNode* rhs = childOf(n, "RHS");
        if (!lhs || !rhs) return nullptr;
        const TermPtr l = termFromAst(*lhs, C, env, Position::Value);
        const TermPtr r = termFromAst(*rhs, C, env, Position::Value);
        if (!l || !r) return nullptr;
        const std::string op = scalarOf(n, "op");

        // BUCHAR/3-5, DG-3-Z(a). A `+` with a string on either side is text
        // joining, and it folds HERE -- at the one site that still knows which
        // operator was written and where it stands, so the diagnostic can be
        // positioned and name the repair.
        //
        // Folding at construction rather than deferring is the whole of option
        // (a): what reaches the algebra is always an already-joined atom, so
        // `toPoly`, `canonicalKey` and `@simplify` -- all of which reorder a sum
        // freely -- never see a concatenation they could commute. `"Hello, " +
        // name` cannot become `name + "Hello, "` because there is no term that
        // holds the deferred form.
        if (isStr(l) || isStr(r)) {
            if (op != "+") {
                // Refused where the operator is still visible, rather than at
                // materialisation where only the built term is left. The sort
                // rules would catch it either way -- a string is not an
                // algebraic operand -- but they would catch it having lost which
                // symbol the author actually typed.
                C.error(n, "B0096", "'" + op + "' has no meaning on a compile-time "
                           "string; '+' joins text, and '@length', '@part' and "
                           "'@slice' read it, but a string is not a number and "
                           "has no arithmetic");
                return nullptr;
            }
            // Positioned at the OPERAND that has no text, not at the `+`: the
            // operator is fine and one of its sides is not, and pointing at the
            // side is what tells the reader which one.
            std::string joined;
            if (!appendCompileTimeText(*lhs, l, C, env, joined)) return nullptr;
            if (!appendCompileTimeText(*rhs, r, C, env, joined)) return nullptr;
            return makeStr(std::move(joined));
        }

        if (op == "+") return makeAdd({ l, r });
        if (op == "-") return makeSub(l, r);
        if (op == "*") return makeMul({ l, r });
        if (op == "/") {
            // A quotient of two integers is read as the exact fraction it
            // denotes (BUCHAR/3-15). This is how a materialised fraction comes
            // back (see astFromTerm), and the same reading for one the author
            // wrote: `@text(2./4.)` is `1 / 2`. A zero divisor is excluded, so
            // `1./0.` stays the quotient 3-2T and 3-2U decide about.
            Real num;
            Real den;
            if (realValue(l, num) && realValue(r, den) && num.exact && den.exact &&
                den.value != 0.0) {
                const Real quotient = divReal(num, den);
                if (quotient.exact) return makeReal(quotient);
            }
            return makeDiv(l, r);
        }
        if (op == "^") return makePow(l, r);
        // `==` earns its own message since BUCHAR/3-2X, because it now has a
        // meaning SOMEWHERE — it is how an equation is spelled — and a reader
        // who has just written one for `@solve` needs to be told where the
        // surface ends rather than that the operator is meaningless. It ends at
        // the operand: an equation is dissolved into a residual where it is
        // written, and there is no term that can hold one, so it cannot be
        // named, nested, or built.
        if (op == "==") {
            C.error(n, "B0097", "'==' is how an equation is written for '@solve', and it "
                       "is legal only as one of its operands or inside a listing "
                       "written there. Anywhere else (a declaration body, a "
                       "subexpression, an operand of another operator) write "
                       "the residual instead: 'a - b' rather than 'a == b'");
            return nullptr;
        }
        C.error(n, "B0095", "operator '" + op + "' has no symbolic meaning; a symbolic "
                   "expression is built from + - * / ^ and the numeric builtins");
        return nullptr;
    }

    if (kind == "UnaryOpASTNode") {
        const BaseASTNode* operand = childOf(n, "OPERAND");
        if (!operand) return nullptr;
        const TermPtr x = termFromAst(*operand, C, env, Position::Value);
        if (!x) return nullptr;
        const std::string op = scalarOf(n, "op");
        // Refused here for the same reason the binary arm refuses: `-"a"` is a
        // negation of text, and saying so beats a sort refusal further down that
        // no longer knows a minus sign was written.
        if (isStr(x)) {
            C.error(n, "B0096", "unary '" + op + "' has no meaning on a compile-time "
                       "string");
            return nullptr;
        }
        if (op == "-") return makeNeg(x);
        if (op == "+") return x;
        C.error(n, "unary operator '" + op + "' has no symbolic meaning");
        return nullptr;
    }

    if (kind == "CallASTNode" || kind == "MemberExprASTNode") {
        SymbolicCallSite call;
        if (!readSymbolicCallSite(n, env.scope, call)) {
            C.error(n, "only a named function may be called inside a symbolic "
                       "expression");
            return nullptr;
        }
        std::vector<TermPtr> args;
        for (const BaseASTNode* a = call.arguments; a; a = childOf(*a, "NEXT")) {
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
        const std::string& name = call.name;
        // BUCHAR/3-23: inside a `derive` body a plain name may be one of its
        // bindings, which hide anything outside the recipe. A helper is applied;
        // a binding without formals is an expression and takes no arguments,
        // which is a top-level formal-less `expr`'s rule.
        if (call.renderedName == name) {
            const auto hit = env.helpers.find(name);
            if (hit != env.helpers.end())
                return applyLocalHelper(n, name, hit->second, args, /*applied=*/true, C, env);
            if (env.bodyLocals.count(name)) {
                if (!args.empty()) {
                    C.error(n, "B0056", "symbolic expression '" + name +
                               "' expects 0 argument(s), got " +
                               std::to_string(args.size()));
                    return nullptr;
                }
                return env.subst.at(name);
            }
        }
        // BUCHAR/3-3: a call to a `derive` replays its recipe here, with the
        // formals bound to these argument terms. Checked before the symbolic
        // lookup because the two binding kinds are disjoint by construction
        // (bindName settles any collision on the ordinary reading).
        if (const DeriveDecl* dv = lookupDerive(call.lookupScope, name))
            return runDerive(n, name, *dv, args, C, env);
        // A call to a symbolic expression is substitution, not a runtime call:
        // it is expanded here so it can never reach lowering as an ordinary
        // call to a function that has no code.
        const SymbolicDecl* decl = nullptr;
        Env lookupEnv = env;
        lookupEnv.scope = call.lookupScope;
        if (!resolveDeclaration(n, name, C, lookupEnv, decl)) return nullptr;
        if (decl) return inlineDeclaration(n, name, *decl, args, /*applied=*/true, C, env);
        // `complex(re, im)` over two numeric literals is a LITERAL, and enters
        // the algebra as the constant it is (BUCHAR/3-11).
        //
        // The distinction against `2 + 3`, which deliberately does NOT fold
        // here, is that `2 + 3` is two literals and an operation while this is
        // one literal and no operation: BUCHAR has no complex literal syntax —
        // `I` is a value builtin, not a token, and there is no `4i` suffix
        // (inherited from the 1-3 campaign) — so the constructor call IS how a
        // complex constant is spelled. Reading it as anything else would make
        // `@text(complex(3., 4.))` and `@text(3.)` two different kinds of
        // observation.
        //
        // It also closes the round trip. A complex constant materialises as this
        // call node, so an operator whose result is read back by a second
        // operator — `@text(@integrate[x](exp(I * x)))` — would otherwise see an
        // opaque call where it had just written a number, and render
        // `complex(0, -1) * exp(...)` instead of `-I * exp(...)`.
        //
        // A ZERO IMAGINARY PART IS DELIBERATELY NOT FOLDED, and this is the
        // boundary of the whole representation choice. `makeCpx` normalises such
        // a value to a Num — that invariant is what keeps "a Num is a real
        // number" true and the pre-3-11 numeric sites correct — but at RUNTIME
        // `complex(-1., 0.)` is complex-TYPED, and `sqrt` of it is `0+1i` while
        // `sqrt` of the real -1 is -nan(ind). Folding it to a Num would put the
        // folder and the emitted program into disagreement about exactly that
        // expression, which is the one thing the domain-follows-the-operand rule
        // exists to prevent.
        //
        // The VM has no types — it runs before `build-scopes` — so it cannot
        // represent "complex-typed and real-valued" and must not pretend the
        // question does not arise. Leaving the call standing is the honest
        // answer: it materialises back as itself, nothing folds that should not,
        // and no site can disagree with the runtime.
        if (call.renderedName == "complex" && args.size() == 2
            && isNum(args[0]) && isNum(args[1]) && args[1]->number != 0.0)
            return makeCpx(args[0]->number, args[1]->number);
        return makeCall(call.renderedName, std::move(args));
    }

    C.error(n, "'" + kind + "' cannot appear inside a symbolic expression");
    return nullptr;
}

// ── Term → AST ───────────────────────────────────────────────────────────────

// ── BUCHAR/3-2V(c): the shape a listing takes on its way out ─────────────────
//
// DG-3-R. A listing has no runtime type of its own, so materialising one means
// choosing a target. The Symbolic VM runs at `symbolic-eliminate`, before
// `build-scopes` and `resolve_types`, so it cannot read a declared *type* — but
// it can read the declaration's TYPE **syntax**, which is enough, and that is
// what the walk classifies and threads down.
enum class ListingTarget {
    None,       // no collection context here: a listing may not escape
    Standing,   // an `expr` body — stays `{...}` for later instantiation (3-2P)
    Aggregate,  // declared array/dynarray  -> nested ArrayLiteralASTNode
    ListOf,     // declared list, or no annotation -> nested ListConstructor
    Tuple,      // declared tuple -> TupleLiteralASTNode
};

// A chosen target, plus the declared type node it came from. `typeNode` is
// carried only for `ListOf`, where the constructor has to name an element type
// and the declaration's own spelling must win over anything inferred.
struct ListingTargetSpec {
    ListingTarget kind = ListingTarget::None;
    const BaseASTNode* typeNode = nullptr;
    // The declared LEAF scalar type, found by descending the ELEMENT_TYPE chain.
    // Empty when the declaration names none — the inferred form, or a `tuple`,
    // whose elements are heterogeneous by construction.
    std::string leafTypeName;
};

// The scalar at the bottom of a collection type's ELEMENT_TYPE chain. The guard
// bounds a malformed or cyclic type rather than trusting the tree.
std::string leafElementTypeName(const BaseASTNode* t) {
    for (int guard = 0; t && guard < 16; ++guard) {
        if (isNodeType(*t, "PrimitiveTypeASTNode")) return scalarOf(*t, "name");
        t = childOf(*t, "ELEMENT_TYPE");
    }
    return {};
}

// The statement this walk is currently under, and the declarations to splice in
// front of it (BUCHAR/3-2R).
//
// A statement list is a linked list of links, and there are TWO spellings of one:
// `StmtItemASTNode { STMT, NEXT }` inside a `def` body, and
// `SequenceItemASTNode { ITEM, NEXT }` for the program's own top-level chain.
// Both are handled, because the case that needs this first
// (`var v: list[int] = F(bump());`) stands at top level, not in a body.
//
// Recorded as the LINK rather than the statement, and with the name of the field
// holding it, because prepending means rewiring that link — which the link can do
// to itself. AST nodes carry no parent pointer, and none is needed.
struct StatementSite {
    BaseASTNode* link = nullptr;
    const char*  itemField = nullptr;
    std::vector<std::unique_ptr<BaseASTNode>> pending;
};

// The facts the rewrite walk carries down.
//
// Each of these was added by a different phase and threaded as its own
// parameter; bundling them means the next one is a field rather than a
// signature change at every call site.
struct WalkContext {
    const DeclScope* scope = nullptr;
    // The nearest enclosing statement position, or null where there is none (a
    // module-level initialiser's own subtree, or a symbolic operand list). A
    // nested statement list shadows the outer one simply by being assigned
    // further down the recursion, which is the nearest-enclosing rule for free.
    StatementSite* site = nullptr;
    // `node` is a link in the program's own declaration list
    // (`ProgramASTNode.DECLS` and the `NEXT` chain below it). It exists only to
    // give the top-level statement position a name that a symbolic operand list
    // cannot accidentally answer to; see effectPositionOk.
    bool topLevelChain = false;
    const BaseASTNode* enclosingDecl = nullptr;
    bool insideSymbolicOperand = false;
    ListingTargetSpec listingTarget;
    // Inside a `{...}` that an ANCESTOR will materialise as a whole. The walk is
    // child-first, so without this the inner `{1, 2}` of `{{1, 2}, {3, 4}}` is
    // converted to an array literal before the outer listing has been read as a
    // term, and the outer read then fails on a node that is no longer a listing.
    // Threaded rather than tested locally for the usual reason: the immediate
    // parent of a nested listing is a SequenceItemASTNode, not the listing.
    bool insideListingLiteral = false;
    // Inside a `derive` declaration's subtree. A derive body is a recipe read by
    // `runDerive` through `termFromAst`, not ordinary AST, so the bare-reference
    // rewrite below must not touch it: rewriting `k` to `k()` there would hand
    // the VM a call it would have to expand a second time, at a point where the
    // formals it needs are not bound yet.
    bool insideDeriveDecl = false;
};

// Classify a declaration's TYPE syntax into the shape a listing standing in its
// VALUE must take (BUCHAR/3-2V(c), DG-3-R).
//
// SYNTAX, not types: this runs at `symbolic-eliminate`, before `build-scopes`
// and `resolve_types`, so the type nodes are all that exist — and they are
// enough. A null TYPE is the inferred (`:=`) form, which takes the nested-list
// default, because a listing may be RAGGED — `{{a}, {a+1, a+2}}` is legal and
// no `array[T, n, m]` holds it — so nested `list` is the only target general
// enough to be a default. Re-shaping afterwards is the programmer's explicit
// step through the existing conversion constructors.
ListingTargetSpec classifyListingTarget(const BaseASTNode* typeNode) {
    if (!typeNode) return { ListingTarget::ListOf, nullptr, {} };
    const std::string kind = nodeTypeName(*typeNode);
    const std::string leaf = leafElementTypeName(childOf(*typeNode, "ELEMENT_TYPE"));
    if (kind == "ListTypeASTNode")  return { ListingTarget::ListOf, typeNode, leaf };
    if (kind == "TupleTypeASTNode") return { ListingTarget::Tuple, nullptr, {} };
    if (kind == "ArrayTypeASTNode" || kind == "StaticArrayTypeASTNode"
        || kind == "DynArrayTypeASTNode")
        return { ListingTarget::Aggregate, nullptr, leaf };
    return { ListingTarget::None, nullptr, {} };
}

// The shape a listing assigned to `assignment`'s TARGET takes (BUCHAR/3-29): the
// one it takes initialising that target, read from the TYPE syntax of the
// declaration the name resolves to. Only a bare name has a declaration to read;
// an element or a field is typed by its container, which this stage cannot see.
// An inferred (`:=`) declaration gives no target either: its type is not
// written, and the nested-list default an initialiser takes would contradict it.
ListingTargetSpec assignmentListingTarget(const BaseASTNode& assignment,
                                          const DeclScope* scope) {
    const BaseASTNode* target = childOf(assignment, "TARGET");
    if (!target || !isNodeType(*target, "IdentifierASTNode")) return {};
    const std::string name = scalarOf(*target, "name");
    for (const DeclScope* s = scope; s; s = s->parent) {
        const auto bit = s->bindings.find(name);
        if (bit == s->bindings.end()) continue;
        if (bit->second != BindingKind::Other) return {};
        const auto dit = s->valueDecls.find(name);
        if (dit == s->valueDecls.end()) return {};
        const BaseASTNode* typeNode = childOf(*dit->second, "TYPE");
        return typeNode ? classifyListingTarget(typeNode) : ListingTargetSpec{};
    }
    return {};
}

// Would this term print as an integer? Used only to pick the leaf type of an
// INFERRED nested list, where nothing else says what the elements are.
//
// Deliberately narrow. `Pow` is excluded even over integral arguments because
// this algebra spells division as a negative power, so `Mul(1, Pow(2, -1))` is
// one half; and a `Sym` or `Call` leaf has a type this pass cannot know, where
// `float` is the safe answer because the term algebra is doubles throughout.
bool termIsIntegralNumeric(const TermPtr& t) {
    if (!t) return false;
    // Converted from a `default:`-carrying switch (BUCHAR/3-4). `false` remains
    // the right answer for every kind this does not name, so the behaviour is
    // unchanged — but a `default:` decides that for a kind nobody has thought
    // about yet, and this file's other switch was measured to be invisible to
    // `-Wswitch` for exactly that reason. Enumerating them costs four lines and
    // makes the next kind's author choose.
    struct V {
        bool onNum(const TermPtr& t) const {
            return std::isfinite(t->number) && std::floor(t->number) == t->number;
        }
        // Never integral. This answer chooses whether a literal is emitted as
        // `3` or `3.`, and a complex constant is neither — it materialises as a
        // `complex(re, im)` call, so an `int` element type inferred from it
        // would be wrong about the value it is inferring from.
        bool onCpx(const TermPtr&) const { return false; }
        bool nAry(const TermPtr& t) const {
            for (const auto& a : t->args)
                if (!termIsIntegralNumeric(a)) return false;
            return !t->args.empty();
        }
        bool onAdd(const TermPtr& t) const { return nAry(t); }
        bool onMul(const TermPtr& t) const { return nAry(t); }
        // Deliberately not integral. `Pow` is excluded even over integral
        // arguments because this algebra spells division as a negative power;
        // a `Sym` or `Call` leaf has a type this pass cannot know; and a
        // listing is not a number at all.
        bool onSym(const TermPtr&)     const { return false; }
        bool onPow(const TermPtr&)     const { return false; }
        bool onCall(const TermPtr&)    const { return false; }
        bool onListing(const TermPtr&) const { return false; }
        // Not a number at all, and emphatically not "integral if it parses as
        // one": this answer chooses whether a literal is emitted as `3` or `3.`,
        // and reading digits out of a string to decide would be the
        // string-to-value direction the sort boundary refuses.
        bool onStr(const TermPtr&)     const { return false; }
        bool onUndefined(const TermPtr&) const { return false; }
    };
    return visitTerm(t, V{});
}

// The nesting depth of a listing, or -1 when the depths are not uniform.
//
// Ragged LENGTHS are the whole point — `{{a}, {a+1, a+2}}` is a legal listing,
// and being unable to hold it is exactly why `array[T, n, m]` is not the
// default target. Mixed DEPTH is a different thing and has no type at all:
// `{a, {b, c}}` would need one list holding both a scalar and a list.
int listingDepth(const TermPtr& t, bool& allIntegral) {
    if (!isListing(t)) {
        if (!termIsIntegralNumeric(t)) allIntegral = false;
        return 0;
    }
    if (t->args.empty()) return 1;   // `{}` is an empty list, not a scalar
    int depth = -1;
    for (const auto& a : t->args) {
        const int d = listingDepth(a, allIntegral);
        if (d < 0) return -1;
        if (depth < 0) depth = d;
        else if (depth != d) return -1;
    }
    return depth + 1;
}

// The same depth for a listing already known to be uniform, so the first
// element is representative.
int uniformListingDepth(const TermPtr& t) {
    if (!isListing(t)) return 0;
    if (t->args.empty()) return 1;
    return uniformListingDepth(t->args.front()) + 1;
}

// Everything needed to build a node: which language's types to instantiate, and
// the source position to blame if one of them is later found wanting.
struct Synth {
    std::string prefix;
    ::bucle::lex::Token seed;
    // Force real lexemes for integral values in this subtree. See mulToAst: a
    // division the algebra declined to fold must not be demoted to integer
    // arithmetic on the way out (3-2T).
    bool realLiterals = false;
    // BUCHAR/3-2V(c). `listingType` is the declared type node standing at THIS
    // nesting level, so a declared `list[float]` is not overwritten by an
    // inferred `list[int]`; it is null for the inferred form, where
    // `listingLeafIsInt` decides the leaf instead.
    ListingTarget listing = ListingTarget::Standing;
    const BaseASTNode* listingType = nullptr;
    bool listingLeafIsInt = false;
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
    std::string text = numText(v);
    if (S.realLiterals && text.find('.') == std::string::npos) text += '.';
    node->setFieldStr("text", text);
    return node;
}

// An exact integer past 2^53 (BUCHAR/3-17). `text` carries its digits, which
// is what lowering and the literal-typing rule read; `value` is only its
// rounded double, as it is for any literal that large. A negative one is a
// unary minus over its magnitude, as source spells it: a lexeme carries no
// sign, so `-9007199254740993` as one literal's text is not read as digits.
std::unique_ptr<BaseASTNode> makeIntegerNode(std::int64_t v, const Synth& S) {
    const std::int64_t magnitude = v < 0 ? -v : v;   // never INT64_MIN
    auto node = makeNode("NumberLiteralASTNode", S);
    node->setField("value", static_cast<double>(magnitude));
    std::string text = std::to_string(magnitude);
    if (S.realLiterals) text += '.';
    node->setFieldStr("text", text);
    if (v >= 0) return node;
    auto negation = makeNode("UnaryOpASTNode", S);
    negation->setFieldStr("op", "-");
    negation->setField("OPERAND", node);
    return negation;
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

// The `SequenceItemASTNode { ITEM, NEXT }` chain that every comma-separated
// literal in the grammar uses — array, tuple and listing alike, which is why
// the three listing targets differ only in the node wrapped around it.
// `elemS` is the CHILD synthesis state, since a nested element may take a
// different target than its parent.
std::unique_ptr<BaseASTNode> sequenceChainFromTerms(
    const std::vector<TermPtr>& elems, const Synth& elemS) {
    std::unique_ptr<BaseASTNode> head;
    BaseASTNode* tail = nullptr;
    for (const auto& e : elems) {
        auto item = makeNode("SequenceItemASTNode", elemS);
        item->setField("ITEM", astFromTerm(e, elemS));
        BaseASTNode* raw = item.get();
        if (!head) head = std::move(item);
        else tail->setField("NEXT", item);
        tail = raw;
    }
    return head;
}

// The `ArgItemASTNode { VALUE, NEXT }` chain, positional (NAME stays null).
std::unique_ptr<BaseASTNode> argChainFromTerms(const std::vector<TermPtr>& args,
                                               const Synth& elemS) {
    std::unique_ptr<BaseASTNode> head;
    BaseASTNode* tail = nullptr;
    for (const auto& a : args) {
        auto item = makeNode("ArgItemASTNode", elemS);
        item->setField("VALUE", astFromTerm(a, elemS));
        BaseASTNode* raw = item.get();
        if (!head) head = std::move(item);
        else tail->setField("NEXT", item);
        tail = raw;
    }
    return head;
}

// A copy of a `list[...]` / primitive type node.
//
// Deliberately narrow: only the shapes this pass can itself emit are cloned, so
// an unsupported declared type yields null and the caller falls back to the
// inferred form rather than half-copying something it does not understand.
std::unique_ptr<BaseASTNode> cloneListTypeNode(const BaseASTNode& t, const Synth& S) {
    const std::string kind = nodeTypeName(t);
    if (kind == "PrimitiveTypeASTNode") {
        auto node = makeNode("PrimitiveTypeASTNode", S);
        node->setFieldStr("name", scalarOf(t, "name"));
        return node;
    }
    if (kind == "ListTypeASTNode") {
        const BaseASTNode* inner = childOf(t, "ELEMENT_TYPE");
        if (!inner) return nullptr;
        auto cloned = cloneListTypeNode(*inner, S);
        if (!cloned) return nullptr;
        auto node = makeNode("ListTypeASTNode", S);
        node->setField("ELEMENT_TYPE", cloned);
        return node;
    }
    return nullptr;
}

// `list[list[...[int|float]]]`, `depth` levels of list over the leaf scalar.
std::unique_ptr<BaseASTNode> inferredListElemType(int depth, const Synth& S) {
    auto node = makeNode("PrimitiveTypeASTNode", S);
    node->setFieldStr("name", S.listingLeafIsInt ? "int" : "float");
    std::unique_ptr<BaseASTNode> acc = std::move(node);
    for (int i = 0; i < depth; ++i) {
        auto wrapper = makeNode("ListTypeASTNode", S);
        wrapper->setField("ELEMENT_TYPE", acc);
        acc = std::move(wrapper);
    }
    return acc;
}

// `list[T](e1, …, en)` — NOT the `[e1, …, en]` literal, and the difference is
// load-bearing rather than stylistic. A nested bracket literal against a
// declared `list[list[T]]` is a live segfault (BUCHAR/1-10), because the list
// propagate helper does not recurse into inner literals; the constructor
// self-types through `hook_buchar_resolve_list_constructor` and lowers
// correctly. Materialising through the working path is what lets this phase
// land without 1-10 in front of it.
std::unique_ptr<BaseASTNode> listConstructorFromTerm(const TermPtr& t, const Synth& S) {
    auto node = makeNode("ListConstructorASTNode", S);

    // The element type is cloned from the declaration when there is one, so a
    // declared `list[float]` is not overwritten by an inferred `list[int]`.
    const BaseASTNode* declInner =
        S.listingType ? childOf(*S.listingType, "ELEMENT_TYPE") : nullptr;
    std::unique_ptr<BaseASTNode> elemType;
    if (declInner) elemType = cloneListTypeNode(*declInner, S);
    if (!elemType) elemType = inferredListElemType(uniformListingDepth(t) - 1, S);
    node->setField("ELEMENT_TYPE", elemType);

    Synth ES = S;
    ES.listingType = declInner;
    node->setField("ARGS", argChainFromTerms(t->args, ES));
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
    if (denominator.empty()) return productToAst(numerator, S);

    // A zero denominator can only be here because simplify DECLINED to fold it
    // (3-2T) — before that, `1/0` folded to `+inf` and never reached this
    // function. The term algebra is entirely doubles, so emitting the halves
    // with integer lexemes would turn the language's own IEEE answer into
    // integer division by zero: `let z := 1./0.` prints `inf`, and
    // `@simplify(1./0.)` must not print something else. Materialising may not
    // change the value it materialises.
    Synth D = S;
    for (const auto& f : denominator)
        if (isNumValue(f, 0.0)) { D.realLiterals = true; break; }

    return makeBinaryNode("/", productToAst(numerator, D),
                          productToAst(denominator, D), D);
}

std::unique_ptr<BaseASTNode> astFromTerm(const TermPtr& t, const Synth& S) {
    if (!t) return nullptr;

    struct V {
        const Synth& S;

        // An exact fraction materialises as the quotient of two REAL literals,
        // `p. / q.` (BUCHAR/3-15, DG-3-15-B refined). Not as its rounded value:
        // the rewrite walk is child-first, so a nested operator, an `expr` body
        // and a `let` all read this node back through termFromAst, and a rounded
        // literal would hand the next reader an inexact number. termFromAst reads
        // the quotient back as the same fraction. Nothing is paid for it at run
        // time: IRBuilder's constant folder turns a division of two constants
        // into the one correctly rounded constant, at every optimisation level,
        // so the executable is bit-identical to the rounded literal. Real lexemes
        // regardless of `S.realLiterals`, because `1 / 3` would be integer
        // division.
        std::unique_ptr<BaseASTNode> onNum(const TermPtr& t) const {
            if (isWideInteger(t)) return makeIntegerNode(t->ratio.num, S);
            if (!t->hasRatio) return makeNumberNode(t->number, S);
            Synth R = S;
            R.realLiterals = true;
            return makeBinaryNode(
                "/", makeNumberNode(static_cast<double>(t->ratio.num), R),
                makeNumberNode(static_cast<double>(t->ratio.den), R), R);
        }

        // A complex constant materialises as `complex(re, im)` (BUCHAR/3-11).
        //
        // NOT as `re + im * I`, although complexSurfaceForm says that is what it
        // LOOKS like and although `I` is a value builtin that would resolve. The
        // two are different in what they cost and in what they depend on: the
        // constructor call is one node whose type every later pass reads
        // directly from `builtinReturnTypes`, while the sum would be three nodes
        // whose complex type has to be re-derived by the arithmetic join at each
        // one. Rendering and materialising answer different questions, and this
        // is the second of the two.
        //
        // Both halves are emitted as REAL literals regardless of `S.realLiterals`
        // — `complex(3, 4)` and `complex(3., 4.)` are the same value, but the
        // constructor's parameters are `float`, and an integer lexeme there
        // would depend on an implicit widening rather than on the type it
        // states. Core `ConstValue` has no complex kind and needs none: this is
        // an ordinary call node (see the phase's out-of-scope list).
        std::unique_ptr<BaseASTNode> onCpx(const TermPtr& t) const {
            Synth R = S;
            R.realLiterals = true;
            auto node = makeNode("CallASTNode", S);
            node->setField("CALLEE", makeIdentifierNode("complex", "func_callee", S));
            const std::vector<TermPtr> parts{ makeNum(t->number), makeNum(t->imag) };
            if (auto args = argChainFromTerms(parts, R)) node->setField("ARGS", args);
            return node;
        }

        std::unique_ptr<BaseASTNode> onSym(const TermPtr& t) const {
            const std::size_t dot = t->name.find('.');
            if (dot != std::string::npos) {
                auto member = makeNode("MemberExprASTNode", S);
                member->setField(
                    "OBJECT", makeIdentifierNode(t->name.substr(0, dot), "", S));
                member->setFieldStr("member_name", t->name.substr(dot + 1));
                return member;
            }
            return makeIdentifierNode(t->name, "", S);
        }

        std::unique_ptr<BaseASTNode> onUndefined(const TermPtr&) const {
            return nullptr;
        }

        std::unique_ptr<BaseASTNode> onAdd(const TermPtr& t) const {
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

        std::unique_ptr<BaseASTNode> onMul(const TermPtr& t) const {
            return mulToAst(t, S);
        }

        std::unique_ptr<BaseASTNode> onPow(const TermPtr& t) const {
            // A negative exponent renders as division; splitQuotient already
            // handles a bare (non-product) factor.
            if (isNum(t->args[1]) && t->args[1]->number < 0.0)
                return mulToAst(t, S);
            return makeBinaryNode("^", astFromTerm(t->args[0], S),
                                  exponentAst(t->args[1]), S);
        }

        // BUCHAR/3-16 (D6): a numeric exponent is written in the contract's
        // form, with INTEGER lexemes - `p / q` for a fraction, `n` for an
        // integer - because that is the form a power on a dimensioned base
        // admits, and semantics reads it back as the exact rational. onNum's
        // `p. / q.` keeps a factor exact, but as an exponent it is a real
        // expression no recogniser reads, so `@d` of `x^(3/2)` evaluated for a
        // `float` and was refused for a quantity. termFromAst reads `p / q` back
        // as the same fraction, so the round trip is unchanged. Only a positive
        // exponent arrives: a negative one became a division above.
        std::unique_ptr<BaseASTNode> exponentAst(const TermPtr& e) const {
            if (!isNum(e)) return astFromTerm(e, S);
            Synth E = S;
            E.realLiterals = false;
            if (isFraction(e))
                return makeBinaryNode(
                    "/", makeNumberNode(static_cast<double>(e->ratio.num), E),
                    makeNumberNode(static_cast<double>(e->ratio.den), E), E);
            if (std::floor(e->number) == e->number && std::fabs(e->number) < 1e9)
                return makeNumberNode(e->number, E);
            return astFromTerm(e, S);
        }

        std::unique_ptr<BaseASTNode> onCall(const TermPtr& t) const {
            const std::size_t dot = t->name.find('.');
            if (dot != std::string::npos) {
                auto member = makeNode("MemberExprASTNode", S);
                member->setField(
                    "OBJECT", makeIdentifierNode(t->name.substr(0, dot), "", S));
                member->setFieldStr("member_name", t->name.substr(dot + 1));
                member->setFieldStr("bracket_kind", "()");
                if (auto args = argChainFromTerms(t->args, S))
                    member->setField("ARGS", args);
                return member;
            }
            auto node = makeNode("CallASTNode", S);
            node->setField("CALLEE", makeIdentifierNode(t->name, "func_callee", S));
            if (auto args = argChainFromTerms(t->args, S)) node->setField("ARGS", args);
            return node;
        }

        // A listing takes one of four shapes, chosen by the target the walk
        // classified from the declaration's TYPE syntax (BUCHAR/3-2V(c),
        // DG-3-R). `Standing` is 3-2P's stage-(i) behaviour and stays the
        // default: the listing materialises back into its own surface,
        // `{a, b, c}`, which carries its own rule that it may stand only in a
        // symbolic operand or an `expr` body. The other three are stage (ii).
        //
        // materialize() reaches this only after deciding a listing is at home
        // at the site; everywhere else it refuses before any AST is built.
        std::unique_ptr<BaseASTNode> onListing(const TermPtr& t) const {
            switch (S.listing) {
                case ListingTarget::ListOf:
                    return listConstructorFromTerm(t, S);

                case ListingTarget::Aggregate: {
                    // Nested array literals are what a multi-extent
                    // `array[T, n, m]` / `dynarray` slot already accepts.
                    auto node = makeNode("ArrayLiteralASTNode", S);
                    if (auto head = sequenceChainFromTerms(t->args, S))
                        node->setField("ELEMENTS", head);
                    return node;
                }

                case ListingTarget::Tuple: {
                    // Elements drop to Aggregate: a nested tuple ELEMENT type is
                    // not readable from the outer TupleTypeASTNode here, and the
                    // tuple propagate helper already recurses into a nested
                    // ArrayLiteral for a StaticArray slot. A nested `tuple`
                    // inside a `tuple` is a stated limitation of this phase.
                    auto node = makeNode("TupleLiteralASTNode", S);
                    Synth ES = S;
                    ES.listing = ListingTarget::Aggregate;
                    if (auto head = sequenceChainFromTerms(t->args, ES))
                        node->setField("ELEMENTS", head);
                    return node;
                }

                case ListingTarget::None:
                case ListingTarget::Standing:
                    break;
            }
            auto node = makeNode("ListingLiteralASTNode", S);
            if (auto head = sequenceChainFromTerms(t->args, S))
                node->setField("ELEMENTS", head);
            return node;
        }

        // The return leg of the round trip, and the reason a string is a term at
        // all (BUCHAR/3-5). Unlike a listing there is no target to choose: a
        // compile-time string has exactly one ordinary AST form, and ordinary
        // semantics types a StringLiteralASTNode as `string` with no help from
        // this pass. `makeStringNode` carries the DECODED text -- no source
        // quotes -- which is the same shape the lexer hands an ordinary literal,
        // so nothing downstream can tell a computed string from a written one.
        //
        // This is also the boundary's one legal direction. A term becomes a
        // string literal here; nothing anywhere turns a string into an
        // identifier.
        std::unique_ptr<BaseASTNode> onStr(const TermPtr& t) const {
            return makeStringNode(t->name, S);
        }
    };
    return visitTerm(t, V{ S });
}

// The first non-finite number anywhere in a term, or null (BUCHAR/3-2T).
//
// WHAT THIS CATCHES AND WHAT IT DELIBERATELY DOES NOT. It catches a value the
// Symbolic VM FABRICATED — a number the programmer never wrote and cannot see in
// their own source. Letting one through is out of all proportion to its
// likelihood: `makeNumberNode` writes the literal's `text` with `numText`, "inf"
// contains no '.', and the int-versus-real rule downstream therefore types it as
// an INTEGER, so `let bad := @simplify(1./0.)` compiled silently and printed
// -9223372036854775808.
//
// It does NOT catch a standing `1/0`, which is what `@simplify(1./0.)` now
// returns. That division is one the programmer wrote; the operator declined to
// fold it and handed it back unchanged, so how BUCHAR compiles a literal
// division by zero is a language question and not this pass's to answer. Trying
// to answer it here also breaks inspection, because materialisation is the
// intermediate representation BETWEEN nested operators — the walk materialises
// innermost-first — so refusing the shape would make `@text(@simplify(1./0.))`
// an error rather than the rendering of one.
//
// 3-2T stopped simplify from fabricating these, so this is a backstop rather
// than the fix: a non-finite value can still arrive from arithmetic this pass
// does not own, and nothing that is not a number may reach ordinary AST.
TermPtr nonFiniteIn(const TermPtr& t) {
    if (!t) return nullptr;
    if (t->kind == TermKind::Num && !std::isfinite(t->number)) return t;
    for (const auto& a : t->args)
        if (const TermPtr bad = nonFiniteIn(a)) return bad;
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
    return "an unknown result";
}

const char* ruleName(ResultRule rule) {
    switch (rule) {
        case ResultRule::AlgebraicExpression:       return "an algebraic expression";
        case ResultRule::StringValue:               return "a text string";
        case ResultRule::DimensionType:             return "a dimension type";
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
            return isNodeType(root, "NumberLiteralASTNode")
                || isNodeType(root, "IdentifierASTNode")
                || isNodeType(root, "BinaryOpASTNode")
                || isNodeType(root, "UnaryOpASTNode")
                // Reachable only where materialize() has already decided a
                // listing is at home here — an `expr` body for the first, a
                // declared collection type for the other three (3-2V(c));
                // elsewhere the listing is refused before any AST is built.
                || isNodeType(root, "ListingLiteralASTNode")
                || isNodeType(root, "ArrayLiteralASTNode")
                || isNodeType(root, "TupleLiteralASTNode")
                || isNodeType(root, "ListConstructorASTNode")
                || isNodeType(root, "CallASTNode")
                || isNodeType(root, "MemberExprASTNode")
                // BUCHAR/3-5. The rule's name is older than its membership: it
                // has admitted ListingLiteral, ArrayLiteral, TupleLiteral and
                // ListConstructor since 3-2V, none of which is an algebraic
                // expression either. What it actually decides is which nodes are
                // a legal ordinary-value root, and admissibility as an ALGEBRAIC
                // OPERAND is decided by `Sort` -- one layer, one question each.
                //
                // So an operator that computes a string declares
                // `algebraicResult()` and materialises through the same
                // astFromTerm path as everything else. The alternative, giving
                // every such operator `StringValue`, would still have needed
                // this entry: an `expr` body that folds to a string reaches here
                // with no operator's contract to consult.
                || isNodeType(root, "StringLiteralASTNode");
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
    // The closed-range tail, `a..b`. `value` is the lower bound and `upper` the
    // upper one; both are null unless `isRange` is set. Only `@integrate` reads
    // them today, but they are read here rather than in that operator's arm
    // because the grammar attaches them to every parameter uniformly, and a
    // second reader would be a second place for the field names to drift.
    bool isRange = false;
    const BaseASTNode* upper = nullptr;
};

std::vector<ParamBinding> readParams(const BaseASTNode& symNode) {
    std::vector<ParamBinding> out;
    for (const BaseASTNode* p = childOf(symNode, "PARAMS"); p; p = childOf(*p, "NEXT")) {
        ParamBinding b;
        b.key = scalarOf(*p, "key_name");
        b.binder = scalarOf(*p, "binder");
        b.value = childOf(*p, "VALUE");
        b.isRange = scalarOf(*p, "is_range") == "true";
        b.upper = childOf(*p, "UPPER");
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

// A count written as a literal in a parameter position. Anything else would
// need constant folding, which is a typed-stage capability this stage does not
// have, so the rule is deliberately syntactic.
//
// Shared by the `:` binder (`@d[x:2]`) and the `=` binder (`@series[order = 3]`)
// because the rule is identical and only the spelling differs; `where` names the
// site so each diagnostic still reads as its own operator's.
bool readCountLiteral(const BaseASTNode* value, const BaseASTNode& at, VM& C,
                      const std::string& where, int& out) {
    if (!value || !isNodeType(*value, "NumberLiteralASTNode")) {
        C.error(at, "B0088", where + " must be a non-negative integer literal");
        return false;
    }
    double v = 0.0;
    value->getField("value", v);
    if (v < 0.0 || std::floor(v) != v) {
        C.error(at, "B0088", where + " must be a non-negative integer literal, got " + numText(v));
        return false;
    }
    out = static_cast<int>(v);
    return true;
}

// `@d[x:2]`, `@coefficient[x:2]` — a bare `[x]` means 1 in both operators.
bool readColonCount(const ParamBinding& p, const BaseASTNode& at, VM& C,
                    const std::string& op, const std::string& what, int& out) {
    out = 1;
    if (p.binder != "colon") return true;
    return readCountLiteral(p.value, at, C,
                            "the " + what + " in '@" + op + "[" + p.key + ": ...]'",
                            out);
}

// The parameters that fell to the operator's positional slot, in written order.
//
// `@series` is the first operator to mix a positional slot with a named one, so
// the evaluator has to reproduce the validator's matching rule rather than
// assume every parameter is positional: an exact named slot wins, and whatever
// is left over is positional. Testing `key != "order"` at the call site would
// work today and would be a latent bug the next time an operator grows a second
// named slot.
std::vector<ParamBinding> readPositionalParams(const BaseASTNode& symNode,
                                               const OperatorSig& sig) {
    std::vector<ParamBinding> out;
    for (const auto& p : readParams(symNode)) {
        bool named = false;
        for (const auto& slot : sig.slots)
            if (!slot.name.empty() && slot.name == p.key) { named = true; break; }
        if (!named) out.push_back(p);
    }
    return out;
}

// The value of a named parameter, or nullptr when it is absent.
const BaseASTNode* namedParamValue(const BaseASTNode& symNode,
                                   const std::string& key) {
    for (const auto& p : readParams(symNode))
        if (p.key == key) return p.value;
    return nullptr;
}

bool readOrder(const ParamBinding& p, const BaseASTNode& at, VM& C, int& out) {
    return readColonCount(p, at, C, "d", "differentiation order", out);
}

// Is `t` a bare symbol that is a FORMAL of the template we are inside?
//
// Such a symbol is a placeholder, not a variable: at declaration time it stands
// for whatever a reference will pass, and no operator that needs its VALUE can
// answer yet. Asking this is what separates the two evaluation times an `expr`
// body needs — see the `wrt` arm of `@d`.
bool isUnboundFormal(const TermPtr& t, const Env& env) {
    if (!t || t->kind != TermKind::Sym || !env.enclosingDecl) return false;
    if (env.subst.count(t->name)) return false;   // already bound: it has a value
    for (const BaseASTNode* f = childOf(*env.enclosingDecl, "FORMALS"); f;
         f = childOf(*f, "NEXT"))
        if (scalarOf(*f, "name") == t->name) return true;
    return false;
}

// ── `@select`: deciding a condition (BUCHAR/3-3) ──────────────────────────────
//
// A condition is DECIDED here and never represented. `TermKind` has no boolean and
// no comparison kind, and `termFromAst` refuses `==` outside `@solve`'s operand by
// design, so there is no term a condition could become. This is therefore the
// third operator with its own operand reader, after `@solve`'s `equationFromAst`
// and `@replace`'s `readRewriteRule` — an established pattern, not a new one.
//
// Equality is structural, over the SIMPLIFIED forms, so `2. * x` and `x * 2.`
// agree. That also settles enum-style conditions for free: at `Stage::Untyped`
// there are no types, so `convention == dual_minus_source` is a comparison of two
// `Sym` terms by `canonicalKey` — no enum machinery is involved, and none could
// be, because typing has not run.
//
// Ordered comparisons need both sides to fold to numbers; symbols have no order.
//
// Returns `Eval::Deferred` when the condition still mentions an unbound formal of
// the enclosing declaration. That case is NOT decidable and must not be guessed:
// inside `expr pick(mode, x, y) = @select(mode == fast, x, y);` the formal `mode`
// is a free symbol at declaration time, so comparing it would quietly answer
// "false" and bake the wrong branch into the declaration. `@d[wrt = v]` and
// `@solve[wrt = v]` defer for exactly this reason; so does this.
Eval readSelectCondition(const BaseASTNode& n, VM& C, Env& env, bool& out) {
    if (!isNodeType(n, "BinaryOpASTNode")) {
        C.error(n, "B0091", "'@select' needs a comparison as its condition: write "
                   "'a == b', '!=', '<', '<=', '>' or '>='");
        return Eval::Failed;
    }
    const std::string op = scalarOf(n, "op");
    const BaseASTNode* lhsNode = childOf(n, "LHS");
    const BaseASTNode* rhsNode = childOf(n, "RHS");
    if (!lhsNode || !rhsNode) return Eval::Failed;

    // Read the two sides as terms directly rather than through the `==` arm of
    // termFromAst, which exists to refuse an equation in an ordinary position.
    const TermPtr l = termFromAst(*lhsNode, C, env, Position::Value);
    const TermPtr r = termFromAst(*rhsNode, C, env, Position::Value);
    if (!l || !r) return Eval::Failed;

    // Any still-free formal anywhere in either side postpones the decision to the
    // instantiation that binds it. Checked over every symbol rather than just the
    // top-level term, so `mode * 2. == 4.` defers as readily as `mode == 4.`.
    std::set<std::string> symbols;
    collectSymbols(l, symbols);
    collectSymbols(r, symbols);
    for (const std::string& s : symbols)
        if (isUnboundFormal(makeSym(s), env)) return Eval::Deferred;

    if (op == "==" || op == "!=") {
        const bool same = canonicalKey(simplify(l)) == canonicalKey(simplify(r));
        out = (op == "==") ? same : !same;
        return Eval::Ok;
    }

    const TermPtr ls = simplify(l);
    const TermPtr rs = simplify(r);
    if (!isNum(ls) || !isNum(rs)) {
        C.error(n, "'@select' cannot order '" + op + "' at compile time here: both "
                   "sides must reduce to numbers, and at least one is still "
                   "symbolic. Compare with '==' or '!=' instead");
        return Eval::Failed;
    }
    const double a = ls->number;
    const double b = rs->number;
    if (op == "<")  { out = a <  b; return Eval::Ok; }
    if (op == "<=") { out = a <= b; return Eval::Ok; }
    if (op == ">")  { out = a >  b; return Eval::Ok; }
    if (op == ">=") { out = a >= b; return Eval::Ok; }

    C.error(n, "'" + op + "' is not a comparison '@select' can decide; use "
               "'==', '!=', '<', '<=', '>' or '>='");
    return Eval::Failed;
}

// ── `@table` / `@sum` / `@product`: index ranges (BUCHAR/3-2P) ───────────────

// How many elements one of these operators may produce. Not a correctness
// parameter — the construction is sound at any size — but a compile-time
// resource guarantee, and the first one this VM has needed: every operator
// before these produced an answer no larger than its input, while `@table`'s
// output size is set by a PARAMETER. `@sum[i = 0..1000000]` would otherwise
// build a million-summand Add before simplify() ever saw it.
//
// Refusing loudly rather than compiling slowly is the 3-2I precedent (the
// AC-match limit): a bound that is silently exceeded turns into a mysterious
// hang, and a bound that is reported names both the limit and the number that
// exceeded it.
constexpr int kMaxListingElements = 4096;

// A range endpoint or step, as a compile-time constant.
//
// THIS IS WHERE "the dimension of the model is fixed at compile time" STOPS
// BEING A WISH AND BECOMES A RULE. The bound is read as a TERM and required to
// simplify to a number, which means a literal, a `let`-bound compile-time
// constant, or any arithmetic over them — and specifically NOT a runtime
// variable, whose value does not exist yet when this pass runs. Reading it as a
// term rather than requiring a literal (as readCountLiteral does) is what lets
// `let n_nodes = 8;` be written once and used as a bound everywhere.
bool readListingBound(const BaseASTNode* node, const BaseASTNode& at, VM& C,
                      Env& env, const std::string& what, Real& out) {
    if (!node) {
        C.error(at, what + " is missing");
        return false;
    }
    const TermPtr t = termFromAst(*node, C, env, Position::Value);
    if (!t) return false;
    const TermPtr folded = simplify(t);
    if (!isNum(folded)) {
        C.error(at, "B0088", what + " must be a compile-time constant, but '" +
                    renderText(folded) + "' is not one; a listing's size has to "
                    "be known while the program is being compiled, so a bound "
                    "may use literals and 'let' constants but not a variable");
        return false;
    }
    realValue(folded, out);
    return true;
}

// The same bound as its double, for a site whose limit is far below 2^53.
bool readListingBound(const BaseASTNode* node, const BaseASTNode& at, VM& C,
                      Env& env, const std::string& what, double& out) {
    Real exact;
    if (!readListingBound(node, at, C, env, what, exact)) return false;
    out = exact.value;
    return true;
}

// One index of `@table[i = a..b, step = d]`. The ends and the step carry their
// exactness (BUCHAR/3-17), so a range of integers past 2^53 is counted and
// stepped exactly rather than through their doubles.
struct IndexRange {
    std::string name;
    Real lower{ 0.0 };
    Real upper{ 0.0 };
    Real step{ 1.0 };
};

bool isExactInteger(const Real& r) {
    return r.exact && r.ratio.den == 1;
}

std::string boundText(const Real& r) {
    return isExactInteger(r) ? std::to_string(r.ratio.num) : numText(r.value);
}

// The values this index takes, in order. Separated from the range so the count
// is known before any element is built, which is what lets the size guard fire
// before the work rather than after it.
bool indexValues(const IndexRange& r, const BaseASTNode& at, VM& C,
                 std::vector<Real>& out) {
    if (r.step.value == 0.0) {
        C.error(at, "'step' must not be zero in '@...[" + r.name + " = ...]': "
                    "a zero step never reaches the end of the range");
        return false;
    }
    // Integer ends and step are counted and stepped exactly (BUCHAR/3-17): past
    // 2^53 their doubles would miscount the range and name neighbours of its
    // values. Anything else, or a span that leaves int64, takes the doubles.
    Real exactSpan;
    const bool integral = isExactInteger(r.lower) && isExactInteger(r.upper) &&
                          isExactInteger(r.step);
    if (integral) exactSpan = divReal(addReal(r.upper, negReal(r.lower)), r.step);
    const bool exact = integral && exactSpan.exact;

    const double lower = r.lower.value;
    const double upper = r.upper.value;
    const double step = r.step.value;
    // A step pointing away from the upper bound is a mistake with a silent
    // reading — an empty listing — so it is reported instead. An empty listing
    // is still expressible as `{}`, which says so on purpose.
    const bool runsAway =
        exact ? exactSpan.ratio.num < 0
              : (upper - lower) != 0.0 && ((upper - lower) > 0.0) != (step > 0.0);
    if (runsAway) {
        C.error(at, "'step' runs away from the end of the range in '@...[" +
                    r.name + " = ...]': the range goes from " + boundText(r.lower) +
                    " to " + boundText(r.upper) + " but the step is " +
                    boundText(r.step));
        return false;
    }

    // The count is computed rather than discovered by iterating, so the guard
    // below is checked before anything is allocated.
    const double countReal =
        exact ? static_cast<double>(exactSpan.ratio.num / exactSpan.ratio.den) + 1.0
              : std::floor((upper - lower) / step + 1e-9) + 1.0;
    if (countReal > static_cast<double>(kMaxListingElements)) {
        C.error(at, "B0098", "'@...[" + r.name + " = " + boundText(r.lower) + ".." +
                    boundText(r.upper) + "]' would produce " + numText(countReal) +
                    " elements, and the limit is " +
                    std::to_string(kMaxListingElements));
        return false;
    }

    const int count = static_cast<int>(countReal);
    out.reserve(static_cast<std::size_t>(count));
    // Accumulated as lower + k*step rather than by repeated addition: a repeated
    // `+= 0.1` drifts, and the index values end up in the emitted expression.
    for (int k = 0; k < count; ++k) {
        const double scale = static_cast<double>(k);
        out.push_back(exact ? addReal(r.lower, mulReal(Real(scale), r.step))
                            : Real(lower + scale * step));
    }
    return true;
}

// Read the whole index list of a `@table`-shaped operator.
bool readIndexRanges(const BaseASTNode& symNode, const OperatorSig& sig,
                     const std::string& opName, VM& C, Env& env,
                     std::vector<IndexRange>& out) {
    const std::vector<ParamBinding> params = readPositionalParams(symNode, sig);

    const BaseASTNode* stepNode = namedParamValue(symNode, "step");
    if (stepNode && params.size() != 1) {
        // With several indices there is no answer to "which one does `step`
        // belong to", and picking one silently would be a guess. The repair is
        // to nest, which is expressible.
        C.error(symNode, "'@" + opName + "' accepts 'step' only with a single "
                         "index; with several indices, write the stepped one as "
                         "its own '@" + opName + "'");
        return false;
    }

    std::set<std::string> seen;
    for (const auto& p : params) {
        if (!p.isRange) {
            C.error(symNode, "'@" + opName + "[" + p.key + " = ...]' needs a "
                             "range: write '" + p.key + " = a..b'");
            return false;
        }
        // The same reasoning as `@integrate`'s repeated-variable check: two
        // ranges over one name means the inner one shadows the outer, and the
        // outer index is then unreachable from the body.
        if (!seen.insert(p.key).second) {
            C.error(symNode, "'@" + opName + "' already has an index named '" +
                             p.key + "'");
            return false;
        }

        IndexRange r;
        r.name = p.key;
        if (!readListingBound(p.value, symNode, C, env,
                              "the lower bound of '" + p.key + "'", r.lower))
            return false;
        if (!readListingBound(p.upper, symNode, C, env,
                              "the upper bound of '" + p.key + "'", r.upper))
            return false;
        if (stepNode && !readListingBound(stepNode, symNode, C, env,
                                          "'step'", r.step))
            return false;
        out.push_back(r);
    }
    return true;
}

// Evaluate `body` once per index tuple.
//
// The index is bound through `env.subst`, which termFromAst consults BEFORE it
// resolves declarations. That ordering is what makes the binding a real one: an
// index named `n` shadows a `let n = ...` inside the body for the duration,
// exactly as a formal parameter does, instead of silently losing to it.
//
// `nest` distinguishes the two consumers on one walk: `@table` wants the nested
// structure the indices describe, while `@sum` and `@product` want every element
// flat because they are about to fold them all together anyway.
bool buildTableElements(const BaseASTNode& symNode, const BaseASTNode& body,
                        const std::vector<IndexRange>& ranges, std::size_t depth,
                        bool nest, VM& C, Env& env, int& budget,
                        std::vector<TermPtr>& out) {
    if (depth == ranges.size()) {
        if (--budget < 0) {
            C.error(symNode, "this listing would exceed " +
                             std::to_string(kMaxListingElements) + " elements");
            return false;
        }
        const TermPtr t = termFromAst(body, C, env, Position::Value);
        if (!t) return false;
        out.push_back(simplify(t));
        return true;
    }

    const IndexRange& r = ranges[depth];
    std::vector<Real> values;
    if (!indexValues(r, symNode, C, values)) return false;

    // Saved and restored rather than erased: an outer @table's index of the same
    // name must survive this one, and a body symbol that merely shares a
    // spelling with an index must not be left bound afterwards.
    const auto previous = env.subst.find(r.name);
    const bool had = (previous != env.subst.end());
    const TermPtr saved = had ? previous->second : nullptr;

    bool ok = true;
    for (const Real& v : values) {
        env.subst[r.name] = makeReal(v);
        std::vector<TermPtr> inner;
        if (!buildTableElements(symNode, body, ranges, depth + 1, nest, C, env,
                                budget, inner)) {
            ok = false;
            break;
        }
        if (nest && depth + 1 < ranges.size()) out.push_back(makeListing(std::move(inner)));
        else for (auto& e : inner) out.push_back(std::move(e));
    }

    if (had) env.subst[r.name] = saved;
    else     env.subst.erase(r.name);
    return ok;
}

// An index written as an operand of `@part`. Must be a non-negative integer, and
// the diagnostic reports the value it actually got: an off-by-one in a computed
// index is the likeliest mistake here, and "got 3" is what identifies it.
bool readPartIndex(const BaseASTNode& node, const BaseASTNode& at, VM& C,
                   Env& env, const char* container, const char* unit,
                   std::size_t limit, std::size_t& out) {
    double v = 0.0;
    if (!readListingBound(&node, at, C, env, "a '@part' index", v)) return false;
    if (v < 0.0 || std::floor(v) != v) {
        C.error(at, "a '@part' index must be a non-negative whole number, got " +
                    numText(v));
        return false;
    }
    if (static_cast<std::size_t>(v) >= limit) {
        // `container`/`unit` name what was actually indexed. `@part` reads a
        // listing and, since BUCHAR/3-5, a string; reporting "the listing has 1
        // element(s)" for `@part("x", 5)` would describe a listing the author
        // never wrote.
        C.error(at, "'@part' index " + numText(v) + " is out of range: the " +
                    container + " has " + std::to_string(limit) + " " + unit +
                    "(s), so the last index is " +
                    std::to_string(limit == 0 ? 0 : limit - 1));
        return false;
    }
    out = static_cast<std::size_t>(v);
    return true;
}

// One end of `@slice[at = a..b]`, against a string of `limit` characters.
//
// A sibling of readPartIndex rather than a parameter on it: that function names
// '@part' in each of its three messages, and threading a `who` string through it
// would make every existing caller pass a constant to keep one new one honest.
// The rule is shared through readListingBound, which is where it belongs; only
// the wording differs, which is the same split requireAlgebraic already makes.
bool readSliceBound(const BaseASTNode& node, const BaseASTNode& at, VM& C,
                    Env& env, const char* which, std::size_t limit,
                    std::size_t& out) {
    double v = 0.0;
    const std::string what = std::string("the ") + which + " bound of '@slice'";
    if (!readListingBound(&node, at, C, env, what, v)) return false;
    if (v < 0.0 || std::floor(v) != v) {
        C.error(at, what + " must be a non-negative whole number, got " + numText(v));
        return false;
    }
    if (static_cast<std::size_t>(v) >= limit) {
        C.error(at, what + " is " + numText(v) + ", but the string has " +
                    std::to_string(limit) + " character(s), so the last index "
                    "is " + std::to_string(limit == 0 ? 0 : limit - 1));
        return false;
    }
    out = static_cast<std::size_t>(v);
    return true;
}

// ── `@d` over a listing operand: the Jacobian (BUCHAR/3-2V(a), DG-3-Q) ───────
//
// The rule is a LAW rather than a convention:
//
//     shape(result) = shape(operand) (x) shape(wrt)
//
// The result mirrors the OPERAND's structure, with every scalar leaf replaced by
// the wrt-shaped derivative. So `J[i][j]` is d(F_i)/d(V_j): rows are functions,
// columns are variables.
//
// WHY A LAW AND NOT AN ORDER. It is total, so it reproduces the two cases 3-2P
// already shipped instead of special-casing them — a scalar operand with a
// listing `wrt` is exactly the gradient, and a listing operand with a scalar
// `wrt` is the tangent vector `@d[x](L)` — and it settles nesting with no second
// rule. The rejected reading, "the leftmost slot is the outermost level", would
// have given the transpose because the parameter is written left of the operand;
// it loses because that convention governs REPEATED SLOTS (`@d[x, y]`,
// `@table[i, j]`), not the rank of a parameter against an operand, and because
// t549 already sizes a Jacobian's storage `array[float, @length(F), @length(V)]`.

// The number of scalar leaves in a term: one for anything that is not a listing,
// and the sum over the elements otherwise. Counted rather than assumed, because
// a listing nests arbitrarily and the size guard below multiplies this.
std::size_t leafCount(const TermPtr& t) {
    if (!isListing(t)) return 1;
    std::size_t n = 0;
    for (const auto& a : t->args) n += leafCount(a);
    return n;
}

// Rebuild `t`'s listing structure with `leaf` applied at every scalar leaf.
// `path` names the leaf's position for diagnostics ("[1][0]"), and is empty for
// a scalar operand — which is what keeps the single-expression message exactly
// as it was. A null return means `leaf` failed and has already reported.
template <typename LeafFn>
TermPtr mapListingLeaves(const TermPtr& t, const std::string& path,
                         LeafFn& leaf) {
    if (!isListing(t)) return leaf(t, path);
    std::vector<TermPtr> args;
    args.reserve(t->args.size());
    for (std::size_t i = 0; i < t->args.size(); ++i) {
        TermPtr r = mapListingLeaves(t->args[i],
                                     path + "[" + std::to_string(i) + "]", leaf);
        if (!r) return nullptr;
        args.push_back(std::move(r));
    }
    return makeListing(std::move(args));
}

// The size guard, and the reason `kMaxListingElements` could not simply be
// reused where it stands. That budget bounds what ONE `@table` produces. `@d` is
// the first operator that MULTIPLIES two already-legal listings: 4096 functions
// in 4096 variables is 16M entries, each of which is then simplified — a compile
// that looks like a hang, which is the failure the 3-2I and 3-2P bounds exist to
// prevent. Both factors are reported, because "64 x 4096" is what identifies the
// mistake and a bare limit does not.
bool checkDerivativeSize(const BaseASTNode& at, VM& C, std::size_t rows,
                         std::size_t columns) {
    if (static_cast<double>(rows) * static_cast<double>(columns)
        <= static_cast<double>(kMaxListingElements))
        return true;
    C.error(at, "B0098", "'@d' would build " + std::to_string(rows) + " x " +
                std::to_string(columns) + " derivatives, which exceeds the "
                "limit of " + std::to_string(kMaxListingElements) +
                " elements in a compile-time listing");
    return false;
}

// ── `@substitute`: binding symbols to expressions ────────────────────────────

// Read `@substitute[a = x + 1, b = y]` into the map substituteSymbols wants.
//
// The whole map is built *before* anything is substituted, which is what makes
// the operator simultaneous rather than sequential: no spec value is ever read
// through another spec's replacement, so `[a = b, b = a]` is a swap and the order
// the specs were written in cannot matter.
//
// Spec values are read in the *site's* `env`, so a replacement may mention the
// enclosing declaration's formals and any captured constant —
// `let energy_polar(k, R, phi) = @substitute[x = R*phi](energy)` is the point of
// the operator, and `R`/`phi` are `energy_polar`'s formals, resolved here. They
// are read in `Position::Value`, so a bare symbolic-declaration name is refused
// with the existing reference-position diagnostic rather than silently splicing a
// body whose formals this site would capture.
bool readSubstitutions(const BaseASTNode& symNode, const TermPtr& operand,
                       const std::string& opName, VM& C, Env& env,
                       std::map<std::string, TermPtr>& out) {
    std::set<std::string> symbols;
    std::set<std::string> callNames;
    collectSymbols(operand, symbols);
    collectCallNames(operand, callNames);

    for (const auto& p : readParams(symNode)) {
        if (out.count(p.key) != 0) {
            C.error(symNode, "B0089", "'@" + opName + "' binds '" + p.key + "' twice; a symbol "
                             "can have only one replacement");
            return false;
        }

        // Defensive: shape validation has already required the '=' binder, which
        // the grammar cannot produce without a value.
        if (!p.value) {
            C.error(symNode, "parameter '" + p.key + "' of '@" + opName + "' needs a "
                             "value: write '" + p.key + " = <expression>'");
            return false;
        }

        // A key that binds nothing is accepted and does nothing (DG-3-E3, revised
        // 2026-07-30). It is deliberately NOT an error, because whether a key
        // binds is a *computed* property of the operand rather than a statement of
        // intent, and the multivariate chain rule proves it: one uniform map is
        // applied to every partial derivative of a family, and differentiation
        // erases variables. With `u(A, B) = A + B^2`,
        //
        //     @substitute[A = a(x,y), B = b(x,y)](@d[A](u))   # operand is 1
        //     @substitute[A = a(x,y), B = b(x,y)](@d[B](u))   # operand is 2*B
        //
        // the first operand has no symbols at all and the second has only `B`. The
        // map must stay uniform — varying it per term is the error the technique
        // exists to prevent — so vacuity is unavoidable and carries no meaning.
        // Note that "at least one key must bind" fails here too: the first term
        // binds none.
        //
        // What survives is the check about the key's KIND rather than its
        // presence. A name used as a function is never a symbol leaf, whatever
        // operand it meets, so this stays sound where the presence check did not.
        if (symbols.count(p.key) == 0 && callNames.count(p.key) != 0) {
            C.error(symNode, "B0089", "'@" + opName + "' cannot bind '" + p.key +
                             "': it occurs in this expression only as the "
                             "function '" + p.key + "(...)', and substitution "
                             "replaces symbols, not calls");
            return false;
        }

        const TermPtr value = termFromAst(*p.value, C, env, Position::Value);
        if (!value) return false;
        out.emplace(p.key, value);
    }
    return true;
}

// A fully folded value is a numeric scalar or a listing whose leaves are all
// numeric. Any other term kind still represents work that would have to happen
// at runtime, which `@init` deliberately refuses.
//
// isNumeric rather than isNum since BUCHAR/3-11: a complex constant is folded,
// and it materialises — as a `complex(re, im)` call, which is a literal in the
// only spelling BUCHAR has for one. Asking isNum here would have made
// `@init[x = I](x * x)` succeed (it folds to the real -1) while
// `@init[x = I](x + 1.)` failed, which is not a rule anyone could state.
bool isCompileTimeValue(const TermPtr& term) {
    if (isNumeric(term)) return true;
    if (!isListing(term)) return false;
    return std::all_of(term->args.begin(), term->args.end(), isCompileTimeValue);
}

// ── `@replace`: reading pattern variables and rewrite rules ──────────────────

// The bracketed names. A repeatable slot accepts a key twice by construction, so
// the duplicate is caught here exactly as `@collect`'s is; and unlike
// `@collect`, a name that names nothing in the operand is not merely accepted
// but expected — a pattern variable's whole job is to stand for something the
// operand has and the rule does not name.
bool readPatternVariables(const BaseASTNode& symNode, VM& C,
                          std::set<std::string>& out) {
    for (const auto& p : readParams(symNode)) {
        if (!out.insert(p.key).second) {
            C.error(symNode, "B0089", "'@replace' names the pattern variable '" + p.key +
                             "' twice; each variable may appear once");
            return false;
        }
    }
    return true;
}

// Read `pattern == replacement` out of one rule operand.
//
// The `==` is not a comparison here and is not evaluated as one: it is the
// spelling a rewrite rule has, chosen because it is the lowest-precedence
// expression operator and therefore lets a whole rule be one operand with no
// grammar of its own (DG-3-K). Saying so in the diagnostic matters — a reader
// who thinks it is a comparison will expect a boolean.
bool readRewriteRule(const BaseASTNode& ruleNode, const std::set<std::string>& vars,
                     VM& C, Env& env, Rule& out) {
    if (!isNodeType(ruleNode, "BinaryOpASTNode") ||
        scalarOf(ruleNode, "op") != "==") {
        C.error(ruleNode, "B0090", "each operand of '@replace' after the first must be a "
                          "rewrite rule written 'pattern == replacement'");
        return false;
    }

    const BaseASTNode* lhs = childOf(ruleNode, "LHS");
    const BaseASTNode* rhs = childOf(ruleNode, "RHS");
    if (!lhs || !rhs) return false;

    // Both sides are read in the site's `env` and in value position, for the
    // reason `@substitute`'s spec values are: a rule may mention the enclosing
    // declaration's formals and any captured constant, but a bare symbolic
    // declaration name would splice a body whose formals this site would
    // capture, and that is refused with the existing reference-position
    // diagnostic rather than silently.
    out.pattern = termFromAst(*lhs, C, env, Position::Value);
    if (!out.pattern) return false;
    out.replacement = termFromAst(*rhs, C, env, Position::Value);
    if (!out.replacement) return false;

    // A bare variable matches every subterm at the first node it is tried, so
    // the rule would replace the whole expression and nothing else could ever be
    // reached. It is always a mistake, and it has an exact repair.
    if (out.pattern->kind == TermKind::Sym &&
        vars.count(out.pattern->name) != 0) {
        C.error(ruleNode, "B0090", "the pattern '" + out.pattern->name +
                          "' is a bare pattern variable, so it matches the whole "
                          "expression; use '@substitute[" + out.pattern->name +
                          " = ...]' to bind a symbol");
        return false;
    }

    // A variable the pattern never binds cannot be instantiated, so the
    // replacement would carry a free symbol that looks like a value and is not.
    // Unlike a vacuous @substitute key (DG-3-E3), this is a statement of intent
    // that cannot be satisfied by any operand whatsoever, so it is an error.
    std::set<std::string> patternSymbols;
    std::set<std::string> replacementSymbols;
    collectSymbols(out.pattern, patternSymbols);
    collectSymbols(out.replacement, replacementSymbols);
    for (const auto& name : replacementSymbols) {
        if (vars.count(name) == 0) continue;          // an ordinary free symbol
        if (patternSymbols.count(name) != 0) continue;
        C.error(ruleNode, "B0090", "the pattern variable '" + name + "' occurs in the "
                          "replacement but not in the pattern, so nothing would "
                          "bind it");
        return false;
    }
    return true;
}

// ── `@collect` / `@coefficient`: naming symbols to group or extract ──────────

// Both operators take a repeatable list of symbol names, and both need the same
// two checks the generic validator cannot make. A `repeatable` slot accepts a
// key twice by construction, so the duplicate is caught here; and a name that
// occurs only as a callee is never a symbol leaf, so grouping or extracting by
// it is a mistake whatever the operand contains — the surviving half of
// `@substitute`'s rule (DG-3-E3), which asks about the name's *kind* rather than
// its presence.
//
// A name that occurs nowhere at all is accepted and simply matches nothing, for
// the reason `@substitute` settled on: whether a name occurs is a computed
// property of the operand, not a statement of intent.
bool readSymbolNames(const BaseASTNode& symNode, const TermPtr& operand,
                     const std::string& op, VM& C,
                     std::vector<ParamBinding>& out) {
    std::set<std::string> symbols;
    std::set<std::string> callNames;
    collectSymbols(operand, symbols);
    collectCallNames(operand, callNames);

    std::set<std::string> seen;
    for (const auto& p : readParams(symNode)) {
        if (!seen.insert(p.key).second) {
            C.error(symNode, "B0089", "'@" + op + "' names '" + p.key + "' twice; each "
                             "symbol may appear once");
            return false;
        }
        if (symbols.count(p.key) == 0 && callNames.count(p.key) != 0) {
            C.error(symNode, "B0089", "'@" + op + "' cannot use '" + p.key +
                             "': it occurs in this expression only as the "
                             "function '" + p.key + "(...)', and this operator "
                             "works on symbols, not calls");
            return false;
        }
        out.push_back(p);
    }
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

// `@simplify[goal = ...]`, read through the same two-shape enum mechanism.
// An absent parameter is the documented default, and an unrecognised word
// cannot reach here — validation restricted the spelling to the table's enum.
Goal readGoal(const BaseASTNode& symNode) {
    const std::string spelling = enumParamSpelling(symNode, "goal");
    return spelling.empty() ? defaultGoal() : goalFromSpelling(spelling);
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
        C.error(symNode, "B0099", "'@text[mode=units]' needs an operand whose physical "
                         "quantity type is known here; " + why);
        return false;
    }
    out = ::bucle::langs::buchar::sem::buchar_quantity_unit_label(*ty, C.sem);
    return true;
}

// ── `@log`: the compile-time effect operator ─────────────────────────────────

// The compile-time text of an operand.
//
// A compile-time TEXT slot: `@log`'s message and `tag`, and `@save`/`@snapshot`'s
// `file` and `name`.
//
// BUCHAR/3-5 RETIRED THE PARALLEL EVALUATOR THAT USED TO LIVE HERE. It was a
// second reader of the same small grammar -- string, number and boolean
// literals, joined with `+`, with a nested `@text` absorbed -- written beside
// the term algebra because `TermKind` had no string and `termFromAst` therefore
// rejected a string literal by design. Once a string is a term, that reason is
// gone: this is `termFromAst` plus the requirement that what comes back be text.
//
// The three consequences are the point of the phase. The slot now accepts
// anything the algebra can fold, so `@save[file = "m_" + @length(L) + ".buex"]`
// works where the old reader accepted only a literal. A string bound to a name
// reaches it, because the name resolves through the ordinary term path. And
// there is exactly one place left that decides what compile-time text is, so the
// two readings can no longer drift.
//
// `who` names the operator asking. It is carried on the Env rather than passed
// down, because the node that fails is usually one operand deep -- a `+` reports
// at the side that has no text -- and every reader between here and there would
// otherwise have to forward a string it does not use.
bool readCompileTimeText(const BaseASTNode& n, VM& C, Env& env,
                         const std::string& who, std::string& out) {
    // Saved and restored rather than assigned: a text slot can be read while
    // another is being read (a `derive` replaying a `@log` whose message calls a
    // declaration that itself logs), and the inner read must not leave the outer
    // one naming the wrong operator.
    const std::string outer = env.textSite;
    env.textSite = who;
    const TermPtr t = termFromAst(n, C, env, Position::Value);
    const bool ok = t && appendCompileTimeText(n, t, C, env, out);
    env.textSite = outer;
    return ok;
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

enum class LogWhen { Default, Declaration, Replay, Both };

LogWhen readLogWhen(const BaseASTNode& symNode) {
    const std::string spelling = enumParamSpelling(symNode, "when");
    if (spelling == "declaration") return LogWhen::Declaration;
    if (spelling == "replay") return LogWhen::Replay;
    if (spelling == "both") return LogWhen::Both;
    return LogWhen::Default;
}

bool logRunsAt(LogWhen when, const Env& env) {
    if (when == LogWhen::Default)
        when = env.insideDerive ? LogWhen::Replay : LogWhen::Declaration;
    return when == LogWhen::Both ||
           (when == LogWhen::Declaration &&
            env.logMoment == LogMoment::Declaration) ||
           (when == LogWhen::Replay && env.logMoment == LogMoment::Replay);
}

bool logReplays(LogWhen when) {
    return when == LogWhen::Default || when == LogWhen::Replay ||
           when == LogWhen::Both;
}

bool readLogSpec(const BaseASTNode& symNode, VM& C, Env& env, LogSpec& out) {
    for (const auto& p : readParams(symNode)) {
        if (p.key == "date")    { out.date    = true; continue; }
        if (p.key == "time")    { out.time    = true; continue; }
        if (p.key == "elapsed") { out.elapsed = true; continue; }
        if (p.key == "rewrite") { out.truncate = true; continue; }
        if (p.key == "when") continue;

        // `tag` and `file` carry text. Shape validation has already required the
        // '=' binder; what the value *is* is not something the signature table
        // describes, so it is checked here.
        if (!p.value) {
            C.error(symNode, "parameter '" + p.key + "' of '@log' needs a text value");
            return false;
        }
        std::string text;
        if (!readCompileTimeText(*p.value, C, env, "log", text)) return false;
        if (p.key == "tag") out.tag = std::move(text);
        else                out.file = std::move(text);
    }

    if (out.truncate && out.file.empty()) {
        C.error(symNode, "B0100", "'@log[rewrite]' also needs 'file = \"...\"': 'rewrite' "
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
// the file shows another. Repeated emissions from the SAME replayed site have
// already consumed their `rewrite` switch before reaching this helper.
std::ostream* sinkFor(const BaseASTNode& at, const LogSpec& spec, VM& C) {
    if (spec.file.empty()) return &std::cout;

    const auto it = C.logSinks.find(spec.file);
    if (it != C.logSinks.end()) {
        if (spec.truncate) {
            C.error(at, "B0100", "'" + spec.file + "' is already being written by an "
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
                 VM& C, Env& env, VMResult& out) {
    const LogWhen when = readLogWhen(symNode);
    if (!env.insideDerive &&
        (when == LogWhen::Replay || when == LogWhen::Both)) {
        C.error(symNode, "B0100", "'when = " + enumParamSpelling(symNode, "when") +
                         "' is meaningful only for an '@log' inside a 'derive' "
                         "body; an ordinary '@log' runs at declaration time");
        return Eval::Failed;
    }

    if (!logRunsAt(when, env)) {
        out = VoidResult{};
        return Eval::Ok;
    }

    LogSpec spec;
    if (!readLogSpec(symNode, C, env, spec)) return Eval::Failed;

    std::string message;
    if (!readCompileTimeText(operandNode, C, env, "log", message))
        return Eval::Failed;

    // `rewrite` describes the first emission of one source site to one path.
    // A replayed site then appends on later invocations instead of diagnosing
    // itself for requesting the same initial opening mode again.
    if (spec.truncate) {
        const auto key = std::make_pair(&symNode, spec.file);
        if (!C.logRewriteSites.insert(key).second) spec.truncate = false;
    }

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

// ── `@snapshot` / `@save` / `@load`: persisting a symbolic expression ────────
//
// A saved file is *exactly BUCHAR source* — a well-formed module holding the
// expression as an ordinary symbolic declaration, alongside its metadata as
// ordinary value declarations. That choice does the work of a file format
// without being one: the writer is `renderText`, which already exists for
// `@text`, and the reader is the real parser followed by `termFromAst`, which
// already exists for every declaration in the language. A loaded expression is
// therefore checked by the real checker, exactly as if it had been typed here.
//
// The metadata is declarations rather than a comment header because comments do
// not survive lexing (`LexerSpec::skipCommentsToWhitespace`): they never reach
// the token stream, so a comment header could only be read by hand-scanning the
// raw file before parsing — a second, ad-hoc parser beside the real one. As
// declarations, header and payload are validated by the same machinery in one
// parse, and "is this a saved expression?" becomes a question about the AST
// rather than about the text.
//
// The `_` prefix on the metadata names is load-bearing: a module exports every
// name except the `_`-prefixed ones, so a saved file renamed to `.bu` and
// imported yields the expression alone, with its bookkeeping invisible.

// A saved file is ordinary BUCHAR source, so nothing but the extension separates
// an emitted artifact from hand-written code — and because the writer truncates,
// that separation is what stands between a mistyped path and destroyed source.
const char kBuexExtension[] = ".buex";

// The metadata declarations the writer emits and the reader looks for.
const char kVersionDecl[] = "_buex_version";
const char kKeyDecl[]     = "_buex_key";
const char kSavedDecl[]   = "_buex_saved";
const int  kBuexVersion   = 1;

struct SaveSpec {
    std::string file;
    std::string name;          // explicit `name = "..."`, empty when absent
    bool        provenance = false;
};

bool readSaveSpec(const BaseASTNode& symNode, const std::string& who, VM& C,
                  Env& env, SaveSpec& out) {
    for (const auto& p : readParams(symNode)) {
        if (p.key == "provenance") { out.provenance = true; continue; }

        // `file` and `name` carry text. Shape validation has already required
        // the '=' binder; what the value *is* is not something the signature
        // table describes, so it is checked here.
        if (!p.value) {
            C.error(symNode, "parameter '" + p.key + "' of '@" + who +
                             "' needs a text value");
            return false;
        }
        std::string text;
        if (!readCompileTimeText(*p.value, C, env, who, text)) return false;
        if (p.key == "file") out.file = std::move(text);
        else                 out.name = std::move(text);
    }
    return true;
}

// The extension guard. Refusing rather than silently appending the extension is
// deliberate: a program that names a file should get that file or a diagnostic,
// never a third path it did not write.
bool checkBuexExtension(const BaseASTNode& at, const std::string& file,
                        const std::string& who, VM& C) {
    if (std::filesystem::path(file).extension() == kBuexExtension) return true;
    // `@load` shares the guard but neither writes nor truncates, so it gets only
    // the rule, not the reason a save needs it.
    if (who == "load") {
        C.error(at, "B0101", std::string("'@load' reads a saved expression, so its "
                    "file must end in '") + kBuexExtension + "'; '" + file + "' does not");
        return false;
    }
    C.error(at, "B0101", "'@" + who + "' writes a saved expression, so its file must end "
                "in '" + kBuexExtension + "'; '" + file + "' does not. The "
                "extension is what keeps a save from overwriting source: '@" +
                who + "' truncates the file it writes");
    return false;
}

// The saved file is a well-formed module, so its `module` line must be a legal
// identifier — and for the file to be importable after a rename to `.bu` that
// identifier has to be the file *stem*, since that is what module resolution
// compares against. Anything the stem holds that an identifier may not is folded
// to '_'.
std::string moduleNameFromPath(const std::string& file) {
    const std::string stem = std::filesystem::path(file).stem().string();
    std::string out;
    for (const char ch : stem) {
        const unsigned char u = static_cast<unsigned char>(ch);
        out += (std::isalnum(u) || ch == '_') ? ch : '_';
    }
    if (out.empty()) return {};
    if (std::isdigit(static_cast<unsigned char>(out.front())))
        out.insert(out.begin(), '_');
    return out;
}

// Which declaration a save site is saving, and with which formals.
//
// Two sources, in order. A bare reference operand names the declaration outright
// (`@save[...](my_expr)`) — the standalone form. Otherwise the site stands
// inside a declaration's own body (`let f(x) = @snapshot[...](...)`), and that
// declaration is the one being saved.
//
// The formals are not decoration: `@load` binds them positionally, so they are
// the loaded expression's entire interface. Nothing else can supply them, since
// the term algebra cannot tell a formal from a captured constant.
bool resolveSavedDeclaration(const BaseASTNode& symNode,
                             const BaseASTNode& operandNode,
                             const std::string& who, VM& C, Env& env,
                             std::string& name,
                             std::vector<std::string>& formals) {
    if (isNodeType(operandNode, "IdentifierASTNode")) {
        const std::string ref = scalarOf(operandNode, "name");
        const SymbolicDecl* decl = nullptr;
        if (!resolveDeclaration(operandNode, ref, C, env, decl)) return false;
        if (decl) {
            name    = ref;
            formals = decl->formals;
            return true;
        }
    }

    if (env.enclosingDecl) {
        name = declaredName(*env.enclosingDecl);
        for (const BaseASTNode* f = childOf(*env.enclosingDecl, "FORMALS"); f;
             f = childOf(*f, "NEXT"))
            formals.push_back(scalarOf(*f, "name"));
        return true;
    }

    C.error(symNode, "'@" + who + "' cannot tell what it is saving: write it "
                     "inside a symbolic declaration, or give it the name of one "
                     "as its operand. A saved expression carries the formals of "
                     "a declaration, and there is none here");
    return false;
}

// The checksum a saved file records, and what a loaded one is checked against.
//
// Keyed over the *normal form* rather than the term as written, and that is the
// whole point rather than a convenience. `renderText` recovers source shape from
// the term algebra, and reparsing it rebuilds a term through the same
// constructors a programmer's source would have used — so `Mul(-1, Mul(k, x))`
// is written `-k * x` and comes back as `Mul(Mul(-1, k), x)`. Those are the same
// expression associated differently, and a checksum that called them different
// would fail on every round trip while proving nothing.
//
// Normalising first makes the key test meaning instead of spelling. It still
// catches what it exists to catch: a hand edit that changes the expression, or a
// renderer that emits something the parser reads back differently. It stops
// being sensitive only to differences `simplify` erases — which, by definition,
// are not differences in meaning.
std::string buexKey(const TermPtr& term) {
    return canonicalKey(simplify(term));
}

// A BUCHAR string literal body. The only values written are a canonical key and
// a timestamp, neither of which can contain these — escaping them anyway costs
// two lines and removes the question.
std::string quoteText(const std::string& text) {
    std::string out = "\"";
    for (const char ch : text) {
        if (ch == '"' || ch == '\\') out += '\\';
        out += ch;
    }
    return out + "\"";
}

// Write the saved file. One target per path per compile: a saved file holds
// exactly one expression, so a second site claiming the same path is a conflict
// rather than an append — the opposite of `@log`, where appending is the point.
bool writeBuex(const BaseASTNode& at, const SaveSpec& spec,
               const std::string& moduleName, const std::string& declName,
               const std::vector<std::string>& formals, const TermPtr& term,
               const std::string& who, VM& C) {
    if (!C.saveTargets.insert(spec.file).second) {
        C.error(at, "B0101", "'" + spec.file + "' has already been written by an earlier "
                    "save in this compile; a saved file holds exactly one "
                    "expression, so writing it twice would discard the first");
        return false;
    }

    const std::filesystem::path path(spec.file);
    if (path.has_parent_path()) {
        std::error_code ec;
        std::filesystem::create_directories(path.parent_path(), ec);
        // Deliberately unchecked: the open below is the real test, and its
        // message names the file the program asked for rather than a directory
        // the program never mentioned.
    }

    // Binary, so the file holds LF on every platform: a saved expression a test
    // compares has to say the same thing on Windows as it does anywhere else.
    std::ofstream out(path, std::ios::binary | std::ios::trunc);
    if (!out.is_open()) {
        C.error(at, "'@" + who + "' cannot open '" + spec.file + "' for writing");
        return false;
    }

    std::string formalList;
    for (std::size_t i = 0; i < formals.size(); ++i) {
        if (i) formalList += ", ";
        formalList += formals[i];
    }

    // The metadata declarations carry explicit types because a BUCHAR value
    // `let` requires one — `let a = 1;` is not a declaration in this language,
    // `let a: int = 1;` is.
    //
    // BUCHAR/1-8: the payload is an `expr` declaration. A `.buex` file is BUCHAR
    // surface syntax that this compiler writes and reads back, so the keyword
    // change is a change to the *file format* — an older file saying
    // `let f(x) = …` no longer parses, and the checked-in fixture had to be
    // rewritten with it. kBuexVersion is what would carry a compatibility story
    // if one is ever wanted; today the format is write-and-read-by-the-same-build.
    out << "module " << moduleName << ";\n\n";
    out << "let " << kVersionDecl << ": int = " << kBuexVersion << ";\n";
    out << "let " << kKeyDecl << ": string = " << quoteText(buexKey(term))
        << ";\n";
    if (spec.provenance) {
        out << "let " << kSavedDecl << ": string = "
            << quoteText(localFieldText("%Y-%m-%d %H:%M:%S")) << ";\n";
    }
    out << "\nexpr " << declName << "(" << formalList << ") = "
        << renderText(term) << ";\n";
    out.flush();
    return out.good();
}

// The work `@snapshot` and `@save` share, in full. They differ only in what
// their caller does with `out`, which is exactly why this is one function with
// two callers rather than one operator synthesising the other: building an
// `@snapshot` node inside `@save` would re-run shape validation, re-enter the
// evaluator, and create a node the rewrite walk never owned.
bool performSnapshot(const BaseASTNode& symNode, const BaseASTNode& operandNode,
                     const std::string& who, VM& C, Env& env, TermPtr& out) {
    SaveSpec spec;
    if (!readSaveSpec(symNode, who, C, env, spec)) return false;
    if (!checkBuexExtension(symNode, spec.file, who, C)) return false;

    const std::string moduleName = moduleNameFromPath(spec.file);
    if (moduleName.empty()) {
        C.error(symNode, "'@" + who + "' cannot derive a module name from '" +
                         spec.file + "': a saved file is a BUCHAR module, so its "
                         "name must be a legal identifier");
        return false;
    }

    std::string declName;
    std::vector<std::string> formals;
    if (!resolveSavedDeclaration(symNode, operandNode, who, C, env, declName,
                                 formals))
        return false;
    if (!spec.name.empty()) declName = spec.name;

    // Unreachable today, and kept because what makes it unreachable is a
    // property of the *grammar* rather than of this file: a symbolic declaration
    // must have at least one formal (`let two() = 2;` does not parse), so every
    // path above yields a non-empty list. Should that ever change, an expression
    // with no formals could not be loaded back — `@load` binds formals through
    // its operands and the operand list cannot be empty — and this refuses to
    // write an artifact that would only look like it works.
    if (formals.empty()) {
        C.error(symNode, "'@" + who + "' cannot save '" + declName +
                         "': it has no formals, and '@load' binds a saved "
                         "expression's formals through its operands, so a "
                         "formal-less expression could never be loaded back");
        return false;
    }

    const TermPtr term = termFromAst(operandNode, C, env, Position::Reference);
    if (!term) return false;
    if (containsUndefined(term)) {
        C.error(symNode, "B0101", "'@" + who + "' cannot save 'undefined': it has no "
                         "BUCHAR source expression that '@load' could parse");
        return false;
    }

    if (!writeBuex(symNode, spec, moduleName, declName, formals, term, who, C))
        return false;

    out = term;
    return true;
}

// What `@load` recovered from a saved file, before its formals are bound.
struct LoadedBuex {
    std::vector<std::string> formals;
    const BaseASTNode*       body = nullptr;
    std::string              key;
};

// Read the saved file's declarations. One walk over the parsed program: the
// metadata and the payload are the same kind of thing to the parser, so they are
// the same kind of thing here.
bool readBuexDecls(const BaseASTNode& root, const std::string& file,
                   const BaseASTNode& at, VM& C, LoadedBuex& out) {
    int  version  = -1;
    bool sawKey   = false;
    std::size_t payloads = 0;

    for (const BaseASTNode* link = childOf(root, "DECLS"); link;
         link = childOf(*link, "NEXT")) {
        const BaseASTNode* item = childOf(*link, "ITEM");
        if (!item) continue;

        const std::string kind = nodeTypeName(*item);
        if (kind == "LetValueDeclASTNode") {
            const std::string name  = declaredName(*item);
            const BaseASTNode* value = childOf(*item, "VALUE");
            if (!value) continue;
            if (name == kVersionDecl && isNodeType(*value, "NumberLiteralASTNode")) {
                double v = 0.0;
                value->getField("value", v);
                version = static_cast<int>(v);
            } else if (name == kKeyDecl &&
                       isNodeType(*value, "StringLiteralASTNode")) {
                out.key = scalarOf(*value, "text");
                sawKey  = true;
            }
        } else if (kind == "ExpressionDeclASTNode") {
            ++payloads;
            if (payloads == 1) {
                out.body = childOf(*item, "BODY");
                for (const BaseASTNode* f = childOf(*item, "FORMALS"); f;
                     f = childOf(*f, "NEXT"))
                    out.formals.push_back(scalarOf(*f, "name"));
            }
        }
    }

    // The version declaration is what makes "is this a saved expression?" a
    // parsed question rather than a guess about the file's name.
    if (version < 0) {
        C.error(at, "B0102", "'" + file + "' is not a saved expression: it declares no '" +
                    std::string(kVersionDecl) + "'");
        return false;
    }
    if (version != kBuexVersion) {
        C.error(at, "'" + file + "' was saved as format version " +
                    std::to_string(version) + ", and this compiler reads " +
                    std::to_string(kBuexVersion));
        return false;
    }
    if (payloads != 1) {
        C.error(at, "'" + file + "' must hold exactly one symbolic declaration, "
                    "and holds " + std::to_string(payloads));
        return false;
    }
    if (!out.body) {
        C.error(at, "'" + file + "' holds a symbolic declaration with no body");
        return false;
    }
    if (!sawKey) {
        C.error(at, "'" + file + "' declares no '" + std::string(kKeyDecl) +
                    "', so what it holds cannot be checked against what it says "
                    "it holds");
        return false;
    }
    return true;
}

Eval evaluateLoad(const BaseASTNode& symNode,
                  const std::vector<const BaseASTNode*>& operands, VM& C,
                  Env& env, VMResult& out) {
    SaveSpec spec;
    if (!readSaveSpec(symNode, "load", C, env, spec)) return Eval::Failed;
    if (!checkBuexExtension(symNode, spec.file, "load", C)) return Eval::Failed;

    const std::filesystem::path path(spec.file);
    std::error_code ec;
    if (!std::filesystem::exists(path, ec)) {
        C.error(symNode, "B0102", "'@load' cannot find '" + spec.file +
                         "' (resolved against the compiler's working directory)");
        return Eval::Failed;
    }

    auto provider = ::bucle::lang::ProviderRegistry::instance().make("buchar");
    if (!provider) {
        C.error(symNode, "'@load' cannot obtain the BUCHAR parser to read '" +
                         spec.file + "'");
        return Eval::Failed;
    }

    // The same entry point module resolution uses to read a unit, so a saved
    // file is parsed by the same parser in both compilation modes — which is
    // what makes cross-mode divergence impossible here rather than merely
    // unlikely.
    std::unique_ptr<BaseASTNode> root;
    if (!provider->parse_file_with_spec(spec.file, root, provider->lexer_spec())
        || !root) {
        C.error(symNode, "'@load' cannot parse '" + spec.file + "'");
        return Eval::Failed;
    }

    LoadedBuex loaded;
    if (!readBuexDecls(*root, spec.file, symNode, C, loaded)) return Eval::Failed;

    if (loaded.formals.size() != operands.size()) {
        C.error(symNode, "B0056", "'" + spec.file + "' holds an expression with " +
                         std::to_string(loaded.formals.size()) +
                         " formal(s), so '@load' needs that many operand(s) to "
                         "bind them, and got " + std::to_string(operands.size()));
        return Eval::Failed;
    }

    // The operands are read where the `@load` stands — they are this program's
    // expressions — and then bound to the saved formals. A bare name renames;
    // anything else substitutes. Either way this is the call the programmer
    // would have written had the declaration been in this file.
    Env inner;
    inner.inlining = env.inlining;
    inner.scope    = C.newScope(nullptr);   // the saved file binds nothing here
    for (std::size_t i = 0; i < operands.size(); ++i) {
        const TermPtr arg = termFromAst(*operands[i], C, env, Position::Value);
        if (!arg) return Eval::Failed;
        inner.subst.emplace(loaded.formals[i], arg);
    }

    const TermPtr term = termFromAst(*loaded.body, C, inner, Position::Value);
    if (!term) return Eval::Failed;

    // What the file says it holds, checked against what it holds. The key is
    // computed over the *unbound* body, so it verifies the file rather than this
    // particular call: re-render and re-key the saved declaration alone.
    Env bare;
    bare.scope = inner.scope;
    if (const TermPtr saved = termFromAst(*loaded.body, C, bare, Position::Value)) {
        const std::string actual = buexKey(saved);
        if (actual != loaded.key) {
            C.error(symNode, "B0102", "'" + spec.file + "' does not hold what it says it "
                             "holds: its recorded key is '" + loaded.key +
                             "' and its expression keys as '" + actual +
                             "'. The file was edited by hand, or written by a "
                             "compiler that renders expressions differently");
            return Eval::Failed;
        }
    }

    // `root` dies here, and that is safe by construction: a term holds no AST.
    // Nothing from the saved file enters this program's tree.
    out = AlgebraicResult{ term };
    return Eval::Ok;
}

// ── `@solve` (BUCHAR/3-2X, decision gate DG-3-S) ─────────────────────────────

// Read one operand as an equation, dissolving `==` into a residual.
//
// WHY THE `==` NEVER BECOMES A TERM. It is not a comparison here — it is the
// spelling an equation has, chosen for DG-3-K's reason: it is the
// lowest-precedence expression operator, so a whole equation is one operand with
// no grammar of its own. Dissolving it at the syntactic surface into `lhs - rhs`
// is what lets the term algebra stay exactly as it is: 3-2U records what a new
// `TermKind` costs (every exhaustive switch, eight files), and an equation kind
// would have earned all of it to be erased again one line later.
//
// The dissolution reaches one level into a WRITTEN listing literal, so
// `{a == b, c == d}` is a system. It cannot reach into a listing a `@table`
// BUILT, because that listing's elements are terms by the time this runs — such
// a system is residual-form, and that asymmetry is stated in the contract rather
// than papered over.
TermPtr equationFromAst(const BaseASTNode& n, VM& C, Env& env, bool nested) {
    if (isNodeType(n, "BinaryOpASTNode") && scalarOf(n, "op") == "==") {
        const BaseASTNode* lhs = childOf(n, "LHS");
        const BaseASTNode* rhs = childOf(n, "RHS");
        if (!lhs || !rhs) return nullptr;
        const TermPtr l = termFromAst(*lhs, C, env, Position::Value);
        const TermPtr r = termFromAst(*rhs, C, env, Position::Value);
        if (!l || !r) return nullptr;
        return makeSub(l, r);
    }

    if (!nested && isNodeType(n, "ListingLiteralASTNode")) {
        std::vector<TermPtr> elements;
        for (const BaseASTNode* e = childOf(n, "ELEMENTS"); e; e = childOf(*e, "NEXT")) {
            const BaseASTNode* item = childOf(*e, "ITEM");
            if (!item) continue;
            const TermPtr t = equationFromAst(*item, C, env, /*nested=*/true);
            if (!t) return nullptr;
            elements.push_back(t);
        }
        return makeListing(std::move(elements));
    }

    // Every operand of `@solve` is a whole equation, so every one of them is an
    // operand ROOT — which is the one position where a bare declaration name
    // means the expression itself. That is what makes `@solve[x](energy)` read
    // the way `@d[x](energy)` does.
    return termFromAst(n, C, env,
                       nested ? Position::Value : Position::Reference);
}

// Flatten a listing into the equations it holds. Recursive, because a system
// built by `@table[i = .., j = ..]` is a listing of listings and the equations
// are its leaves; nothing about a system says its equations must have arrived in
// one flat row.
void collectEquations(const TermPtr& t, std::vector<TermPtr>& out) {
    if (!t) return;
    if (!isListing(t)) {
        out.push_back(t);
        return;
    }
    for (const TermPtr& element : t->args) collectEquations(element, out);
}

// Read the unknowns from whichever of the two slots was written.
//
// `shaped` reports the SHAPE of the request rather than the count, because the
// result law needs the two kept apart: `@solve[wrt = {x}]` asks for a listing of
// one and `@solve[x]` asks for a scalar, and they get different answers.
Eval readSolveUnknowns(const BaseASTNode& symNode, VM& C, Env& env,
                       std::vector<std::string>& unknowns, bool& shaped) {
    const OperatorSig* sig = findOperator("solve");
    if (!sig) return Eval::Failed;

    const std::vector<ParamBinding> positional = readPositionalParams(symNode, *sig);
    const BaseASTNode* wrtNode = namedParamValue(symNode, "wrt");

    if (!wrtNode && positional.empty()) {
        C.error(symNode, "B0089", "'@solve' needs an unknown: write '@solve[x](e)' for a "
                         "named one, or '@solve[wrt = V](E)' to take them from a "
                         "listing");
        return Eval::Failed;
    }
    if (wrtNode && !positional.empty()) {
        C.error(symNode, "B0089", "'@solve' takes either named unknowns ('@solve[x, y]') "
                         "or 'wrt = ...', not both");
        return Eval::Failed;
    }

    if (wrtNode) {
        const TermPtr spec = termFromAst(*wrtNode, C, env, Position::Value);
        if (!spec) return Eval::Failed;
        // `@d`'s silent-zero guard, and needed here for a sharper reason: inside
        // `expr solve_for(v) = @solve[wrt = v](E);` the formal `v` is a free
        // symbol at declaration time, and solving for a symbol that occurs
        // nowhere is a diagnostic. Deferring is what lets the declaration stand
        // until a reference supplies the listing.
        if (isUnboundFormal(spec, env)) return Eval::Deferred;

        shaped = isListing(spec);
        const std::vector<TermPtr> items =
            shaped ? spec->args : std::vector<TermPtr>{ spec };
        for (const TermPtr& v : items) {
            if (!v || v->kind != TermKind::Sym) {
                C.error(symNode, "B0089", "'@solve[wrt = ...]' needs a variable or a "
                                 "listing of variables, but '" + renderText(v) +
                                 "' is not a variable");
                return Eval::Failed;
            }
            unknowns.push_back(v->name);
        }
    } else {
        // Several bare names are a SET of unknowns, not an iteration, so the
        // request is listing-shaped exactly when more than one was written.
        shaped = positional.size() > 1;
        for (const auto& p : positional) unknowns.push_back(p.key);
    }

    std::set<std::string> seen;
    for (const auto& name : unknowns) {
        if (seen.insert(name).second) continue;
        C.error(symNode, "B0089", "'@solve' names '" + name + "' twice; each unknown may "
                         "appear once");
        return Eval::Failed;
    }
    return Eval::Ok;
}

// ── `@dimcheck`: dimensional checking of a `derive` body (BUCHAR/3-2O) ───────
//
// A SECOND INTERPRETER over a recipe's body, beside `runDerive`'s value one and
// sharing its binding fold under a swapped abstract domain. A dimension here is
// a vector of rational exponents over a basis of the recipe's OWN formals — no
// unit system, no `using SYSTEM:`, no entry in `sem.dimNamespaces`, which is just
// as well because `collect_decls` has not run yet and that map is empty.
//
// WHY IT CANNOT RUN THE RECIPE AND INSPECT THE ANSWER. The cheap design — bind
// the formals to fresh symbols, call `runDerive`, read the dimensions off the
// output terms — collapses on the case the phase exists for. `differentiate`'s
// `onSym` returns 0 for every symbol but the variable, so at definition time
// `expr conj = @d[wrt = x](U);` evaluates to 0 and there is nothing left to
// check. The rules below are therefore structural: `dim(@d[wrt = x](F))` is
// `dim(F) - dim(x)` because that is what differentiation does to a dimension,
// whatever the derivative turns out to be.
//
// WHY THE BRACKET IS NOT DECORATION. A recipe's body does not contain the
// relations among its formals — `expr transformed = p * x - U;` is correct
// physics precisely when `dim(p) + dim(x) == dim(U)`, and nothing in the text
// says so. Those relations are the author's to state, and the bracket is where.
// Collected automatically instead: every formal and every body-bound `expr`
// name becomes a generator, and every additive site becomes a REQUIREMENT.
// Checking is then membership — does this requirement follow from the stated
// axioms — which is `DimRelations::reduce` and nothing cleverer.

// The dimension of one expression. A listing has one per element, because `@d`
// over a listing of variables is a gradient and its parts do not share a
// dimension.
struct DimValue {
    bool isListing = false;
    DimVector vec;                  // when !isListing
    std::vector<DimValue> parts;    // when isListing
};

DimValue dimScalar(DimVector v) { DimValue d; d.vec = std::move(v); return d; }
DimValue dimNone() { return DimValue{}; }   // dimensionless

struct DimHelper;

// What the walk carries. `bound` starts as the formals-as-generators map and
// grows one entry per body binding, exactly as `Env::subst` does for values.
struct DimEnv {
    std::map<std::string, DimValue> bound;
    // BUCHAR/3-23: a body's helpers, as `Env::helpers` holds them for values.
    std::map<std::string, std::shared_ptr<const DimHelper>> helpers;
    // Compile-time numeric bindings introduced by `@table`/`@sum`/`@product`.
    // They are deliberately separate from dimensions: an index is
    // dimensionless, but its exact value is also needed when it selects a
    // listing element or stands as a rational exponent.
    std::map<std::string, double> constants;
    const DeclScope* scope = nullptr;
    // Recipes currently being checked, so a recursive `derive` is reported
    // rather than expanded forever. Mirrors `Env::inlining`.
    std::vector<std::string> inlining;
};

// A recipe-local helper in the dimension domain: its body is folded where it is
// applied, under the frame it was written in, with its formals bound to the
// argument dimensions, or left as generators when it is read whole.
struct DimHelper {
    const BaseASTNode* body = nullptr;
    std::vector<std::string> formals;
    DimEnv frame;
};

// Everything one `@dimcheck` invocation accumulates.
struct DimCheck {
    // The axioms the programmer stated, plus every requirement already reported.
    // A reported requirement is ADDED so the rest of the body is still checked
    // against a consistent picture instead of cascading the same discrepancy
    // through every later binding.
    DimRelations known;
    // Requirements the body imposed, in encounter order, for the discovery form.
    std::vector<std::string> derived;
    // Set when the bracket was empty: report rather than reject.
    bool discovery = false;
    bool failed = false;
};

DimValue dimOfAst(const BaseASTNode& n, VM& C, DimEnv& env, DimCheck& K);

// Fold the deliberately small numeric language available while a recipe is
// checked. This is not ordinary constant evaluation: it exists only for range
// bounds, listing indices and table-bound exponents, and therefore accepts
// numeric syntax plus the numeric index bindings above. A recipe formal has no
// value at definition time and correctly declines here.
bool readDimConstant(const BaseASTNode& n, const DimEnv& env, double& out) {
    const std::string kind = nodeTypeName(n);
    if (kind == "NumberLiteralASTNode") {
        n.getField("value", out);
        return true;
    }
    if (kind == "IdentifierASTNode") {
        const auto it = env.constants.find(scalarOf(n, "name"));
        if (it == env.constants.end()) return false;
        out = it->second;
        return true;
    }
    if (kind == "UnaryOpASTNode") {
        const BaseASTNode* operand = childOf(n, "OPERAND");
        if (!operand || !readDimConstant(*operand, env, out)) return false;
        const std::string op = scalarOf(n, "op");
        if (op == "-") out = -out;
        else if (op != "+") return false;
        return true;
    }
    if (kind != "BinaryOpASTNode") return false;

    const BaseASTNode* lhs = childOf(n, "LHS");
    const BaseASTNode* rhs = childOf(n, "RHS");
    double l = 0.0;
    double r = 0.0;
    if (!lhs || !rhs || !readDimConstant(*lhs, env, l) ||
        !readDimConstant(*rhs, env, r))
        return false;
    const std::string op = scalarOf(n, "op");
    if (op == "+") out = l + r;
    else if (op == "-") out = l - r;
    else if (op == "*") out = l * r;
    else if (op == "/" && r != 0.0) out = l / r;
    else if (op == "^") out = ::bucle::runtime::libm::pow(l, r);
    else return false;
    return std::isfinite(out);
}

// A compile-time rational exponent. Deliberately syntactic, as `readCountLiteral`
// is and for its reason: constant folding is a typed-stage capability and this
// stage does not have one.
//
// The denominator search is bounded at 24 because an exponent outside that range
// is not a physical dimension anyone writes, and an unbounded search would turn
// a typo into a plausible-looking fraction.
bool readRationalExponent(const BaseASTNode& n, VM& C, const DimEnv& env,
                          ::bucle::sem::Rational& out) {
    double v = 0.0;
    if (!readDimConstant(n, env, v)) return false;
    for (int den = 1; den <= 24; ++den) {
        const double scaled = v * den;
        const double rounded = std::floor(scaled + 0.5);
        if (std::fabs(scaled - rounded) < 1e-9) {
            out = ::bucle::sem::Rational(static_cast<int>(rounded), den);
            return true;
        }
    }
    (void)C;
    return false;
}

// Require two dimensions to be equal. The residual is the whole diagnostic: it
// names what is missing in the spelling the programmer would paste back.
void requireEqual(const BaseASTNode& at, const DimValue& a, const DimValue& b,
                  const std::string& what, VM& C, DimCheck& K) {
    if (a.isListing != b.isListing) {
        K.failed = true;
        C.error(at, what + " must have the same dimension shape, but one side is "
                    "a listing and the other is a scalar expression");
        return;
    }
    if (a.isListing) {
        if (a.parts.size() != b.parts.size()) {
            K.failed = true;
            C.error(at, "B0103", what + " must have the same dimension shape, but the "
                        "listings contain " + std::to_string(a.parts.size()) +
                        " and " + std::to_string(b.parts.size()) + " element(s)");
            return;
        }
        for (std::size_t i = 0; i < a.parts.size(); ++i)
            requireEqual(at, a.parts[i], b.parts[i], what, C, K);
        return;
    }
    const DimVector residual = K.known.reduce(dimDiv(a.vec, b.vec));
    if (residual.empty()) return;

    // Once stated, assume it. Reporting the same discrepancy at every later
    // binding that inherits it would bury the one place it originates.
    K.known.add(residual);
    const std::string relation = dimStrFormal(residual) + " == dimensionless";

    if (K.discovery) {
        K.derived.push_back(relation);
        return;
    }
    // The residual is reported rather than the raw requirement, because what a
    // reader needs is how far off the two sides are AFTER their own relations
    // are taken into account — `1 / dim(x)^2` points straight at a `p / x` that
    // should have been `p * x`. Advising them to declare that residual
    // dimensionless would usually be nonsense, so the repair is named as the
    // choice it actually is.
    K.failed = true;
    C.error(at, "B0103", "the operands of " + what + " must have the same dimension, and "
                "that does not follow from the stated relations: they differ by " +
                dimStrFormal(residual) +
                ". Either a relation is missing from '@dimcheck', or the body is "
                "wrong");
}

// Rebuild a listing shape with one scalar dimension transform applied at each
// leaf. This is the dimension-domain counterpart of `mapListingLeaves`, used by
// the value interpreter for `@d`'s Jacobian law.
template <typename Leaf>
DimValue mapDimLeaves(const DimValue& value, const Leaf& leaf) {
    if (!value.isListing) return dimScalar(leaf(value.vec));
    DimValue out;
    out.isListing = true;
    out.parts.reserve(value.parts.size());
    for (const DimValue& part : value.parts)
        out.parts.push_back(mapDimLeaves(part, leaf));
    return out;
}

DimValue differentiateDim(const DimValue& value, const DimValue& wrt) {
    if (value.isListing) {
        DimValue out;
        out.isListing = true;
        out.parts.reserve(value.parts.size());
        for (const DimValue& part : value.parts)
            out.parts.push_back(differentiateDim(part, wrt));
        return out;
    }
    if (wrt.isListing) {
        DimValue out;
        out.isListing = true;
        out.parts.reserve(wrt.parts.size());
        for (const DimValue& part : wrt.parts)
            out.parts.push_back(differentiateDim(value, part));
        return out;
    }
    return dimScalar(dimDiv(value.vec, wrt.vec));
}

bool rejectDimRule(const BaseASTNode& at, const std::string& op,
                   const std::string& reason, VM& C, DimCheck& K,
                   DimValue& out) {
    K.failed = true;
    C.error(at, "B0104", "'@" + op + "' is permanently unavailable inside '@dimcheck': " +
                reason);
    out = dimNone();
    return true;
}

bool rejectListingDimRule(const BaseASTNode& at, const std::string& op,
                          VM& C, DimCheck& K, DimValue& out) {
    K.failed = true;
    C.error(at, "B0104", "'@" + op + "' cannot take a listing while '@dimcheck' checks a "
                "recipe: the operator is defined only over scalar algebraic "
                "expressions; only '@d' has an elementwise listing law");
    out = dimNone();
    return true;
}

// Used by compile-time listing selection below; defined after its helpers.
void requireDimensionless(const BaseASTNode& at, const DimValue& d,
                          const std::string& what, VM& C, DimCheck& K);

bool readDimIndexRanges(const BaseASTNode& symNode, const OperatorSig& sig,
                        const std::string& op, VM& C, DimEnv& env, DimCheck& K,
                        std::vector<IndexRange>& out) {
    const std::vector<ParamBinding> params = readPositionalParams(symNode, sig);
    const BaseASTNode* stepNode = namedParamValue(symNode, "step");
    if (stepNode && params.size() != 1) {
        K.failed = true;
        C.error(symNode, "'@" + op + "' accepts 'step' only with a single index");
        return false;
    }

    std::set<std::string> seen;
    for (const ParamBinding& p : params) {
        if (!p.isRange || !p.value || !p.upper) {
            K.failed = true;
            C.error(symNode, "'@" + op + "[" + p.key + " = ...]' needs a closed "
                             "compile-time range while '@dimcheck' checks it");
            return false;
        }
        if (!seen.insert(p.key).second) {
            K.failed = true;
            C.error(symNode, "'@" + op + "' already has an index named '" +
                             p.key + "'");
            return false;
        }

        IndexRange range;
        range.name = p.key;
        double lower = 0.0;
        double upper = 0.0;
        double step = 1.0;
        if (!readDimConstant(*p.value, env, lower) ||
            !readDimConstant(*p.upper, env, upper) ||
            (stepNode && !readDimConstant(*stepNode, env, step))) {
            K.failed = true;
            C.error(symNode, "B0104", "'@" + op + "' has a range whose values are not "
                             "known where '@dimcheck' checks the recipe; a "
                             "replay-time formal cannot determine a definition-"
                             "time listing shape");
            return false;
        }
        range.lower = lower;
        range.upper = upper;
        range.step = step;
        out.push_back(range);
    }
    return true;
}

bool buildDimTableElements(const BaseASTNode& symNode, const BaseASTNode& body,
                           const std::vector<IndexRange>& ranges,
                           std::size_t depth, bool nest, VM& C, DimEnv& env,
                           DimCheck& K, int& budget, std::vector<DimValue>& out) {
    if (depth == ranges.size()) {
        if (--budget < 0) {
            K.failed = true;
            C.error(symNode, "this dimension listing would exceed " +
                             std::to_string(kMaxListingElements) + " elements");
            return false;
        }
        out.push_back(dimOfAst(body, C, env, K));
        return !K.failed;
    }

    const IndexRange& range = ranges[depth];
    std::vector<Real> values;
    if (!indexValues(range, symNode, C, values)) {
        K.failed = true;
        return false;
    }

    const auto boundIt = env.bound.find(range.name);
    const bool hadBound = boundIt != env.bound.end();
    const DimValue savedBound = hadBound ? boundIt->second : dimNone();
    const auto constantIt = env.constants.find(range.name);
    const bool hadConstant = constantIt != env.constants.end();
    const double savedConstant = hadConstant ? constantIt->second : 0.0;

    bool ok = true;
    for (const Real& value : values) {
        env.bound[range.name] = dimNone();
        env.constants[range.name] = value.value;
        std::vector<DimValue> inner;
        if (!buildDimTableElements(symNode, body, ranges, depth + 1, nest, C,
                                   env, K, budget, inner)) {
            ok = false;
            break;
        }
        if (nest && depth + 1 < ranges.size()) {
            DimValue listing;
            listing.isListing = true;
            listing.parts = std::move(inner);
            out.push_back(std::move(listing));
        } else {
            for (DimValue& element : inner)
                out.push_back(std::move(element));
        }
    }

    if (hadBound) env.bound[range.name] = savedBound;
    else env.bound.erase(range.name);
    if (hadConstant) env.constants[range.name] = savedConstant;
    else env.constants.erase(range.name);
    return ok;
}

bool selectDimPart(const BaseASTNode& at,
                   const std::vector<const BaseASTNode*>& indices,
                   DimValue current, VM& C, DimEnv& env, DimCheck& K,
                   DimValue& out) {
    for (const BaseASTNode* indexNode : indices) {
        if (!current.isListing) {
            K.failed = true;
            C.error(at, "a dimension listing has fewer levels than this index "
                        "sequence");
            out = dimNone();
            return false;
        }
        if (current.parts.empty()) {
            K.failed = true;
            C.error(at, "an empty listing has no component dimension to select");
            out = dimNone();
            return false;
        }

        double value = 0.0;
        if (indexNode && readDimConstant(*indexNode, env, value)) {
            if (value < 0.0 || std::floor(value) != value ||
                static_cast<std::size_t>(value) >= current.parts.size()) {
                K.failed = true;
                C.error(at, "a dimension-listing index must identify an existing "
                            "non-negative whole-number component, got " +
                            numText(value));
                out = dimNone();
                return false;
            }
            // Detach the selected child before replacing its owner. Assigning
            // directly from current.parts[...] invalidates the source while
            // DimValue's memberwise assignment replaces current.parts.
            DimValue selected =
                current.parts[static_cast<std::size_t>(value)];
            current = std::move(selected);
            continue;
        }

        // An index that receives its value only when the recipe is replayed is
        // sound exactly when every component it may select has the same shape
        // and dimension under the stated relations.
        if (indexNode)
            requireDimensionless(*indexNode, dimOfAst(*indexNode, C, env, K),
                                 "a listing index", C, K);
        for (std::size_t i = 1; i < current.parts.size(); ++i)
            requireEqual(at, current.parts[i], current.parts.front(),
                         "a listing selection", C, K);
        DimValue selected = current.parts.front();
        current = std::move(selected);
    }
    out = current;
    return !K.failed;
}

// Require a dimensionless operand — a transcendental's argument, an exponent.
void requireDimensionless(const BaseASTNode& at, const DimValue& d,
                          const std::string& what, VM& C, DimCheck& K) {
    if (d.isListing) {
        K.failed = true;
        C.error(at, what + " must be one dimensionless scalar expression, not a "
                    "listing");
        return;
    }
    const DimVector residual = K.known.reduce(d.vec);
    if (residual.empty()) return;
    K.known.add(residual);
    const std::string relation = dimStrFormal(residual) + " == dimensionless";
    if (K.discovery) { K.derived.push_back(relation); return; }
    K.failed = true;
    C.error(at, what + " must be dimensionless, and that does not follow from "
                "the stated relations: it carries " + dimStrFormal(residual) +
                ". Either a relation is missing from '@dimcheck', or the body is "
                "wrong");
}

// Fold a recipe's or an `expr`'s body in the dimension domain, with the formals
// bound to the argument dimensions. One function for both, because the only
// difference is that a `derive` names which bindings it exports.
bool dimOfBody(const BaseASTNode& at, const std::string& name,
               const BaseASTNode* body, const std::vector<std::string>& formals,
               const std::vector<std::string>& outputs, const DeclScope* declScope,
               const std::vector<DimValue>& args, VM& C, DimEnv& env, DimCheck& K,
               std::vector<DimValue>& produced);

// The `@` operators, in the dimension domain.
//
// Most are the identity: a rewriting operator returns a different spelling of
// the same quantity, so it cannot change a dimension. The ones that DO change
// one are the calculus and selection operators, and each is a one-line rule.
// An operator with no rule declines rather than passing, because silence in a
// checker is a false OK.
bool dimOfSymbolic(const BaseASTNode& n, VM& C, DimEnv& env, DimCheck& K,
                   DimValue& out) {
    const std::string op = scalarOf(n, "operation_name");
    const std::vector<const BaseASTNode*> operands = readOperands(n);
    if (operands.empty()) return false;

    const OperatorSig* sig = findOperator(op);
    if (!sig) return false;

    // Dimension-transparent: a different spelling of the same quantity.
    if (op == "simplify" || op == "expand" || op == "canonical" ||
        op == "factor" || op == "together" || op == "collect" ||
        op == "polar" || op == "snapshot") {
        out = dimOfAst(*operands.front(), C, env, K);
        return true;
    }

    if (op == "substitute" || op == "init") {
        out = dimOfAst(*operands.front(), C, env, K);
        for (const ParamBinding& replacement : readPositionalParams(n, *sig)) {
            if (!replacement.value) continue;
            const auto it = env.bound.find(replacement.key);
            const DimValue expected =
                it != env.bound.end()
                    ? it->second
                    : dimScalar({{replacement.key, ::bucle::sem::Rational(1)}});
            const DimValue actual = dimOfAst(*replacement.value, C, env, K);
            requireEqual(*replacement.value, actual, expected,
                         "'@" + op + "[" + replacement.key + " = ...]'",
                         C, K);
        }
        return true;
    }

    if (op == "numerator" || op == "denominator") {
        return rejectDimRule(
            n, op,
            "it partitions the simplified expression into exact quotient "
            "factors, while the dimension domain intentionally retains only "
            "the combined dimension and cannot reconstruct either factor",
            C, K, out);
    }

    if (op == "load") {
        return rejectDimRule(
            n, op,
            "a '.buex' artifact preserves an expression and its formals but no "
            "dimension contract, so loading it cannot provide a definition-time "
            "dimension proof",
            C, K, out);
    }

    // `@length` counts elements; `@text`/`@latex` render. All three yield
    // something with no dimension at all.
    if (op == "length" || op == "text" || op == "latex" || op == "slice") {
        out = dimNone();
        return true;
    }

    if (op == "d") {
        DimValue base = dimOfAst(*operands.front(), C, env, K);
        // The variable comes from the positional slot (`@d[x]`, a name) or from
        // `wrt` (an expression). Each order of differentiation subtracts it once,
        // which is what makes `@d[x:2]` divide by the square.
        const std::vector<ParamBinding> positional = readPositionalParams(n, *sig);
        if (const BaseASTNode* wrt = namedParamValue(n, "wrt")) {
            const DimValue v = dimOfAst(*wrt, C, env, K);
            out = differentiateDim(base, v);
            return true;
        }
        DimVector divisor;
        for (const ParamBinding& p : positional) {
            int order = 1;
            if (!readColonCount(p, n, C, "d", "differentiation order", order))
                return false;
            const auto it = env.bound.find(p.key);
            const DimVector var = (it != env.bound.end()) ? it->second.vec
                                                          : DimVector{{p.key, ::bucle::sem::Rational(1)}};
            divisor = dimMul(divisor,
                             dimPow(var, ::bucle::sem::Rational(order)));
        }
        out = mapDimLeaves(base, [&](const DimVector& leaf) {
            return dimDiv(leaf, divisor);
        });
        return true;
    }

    if (op == "integrate") {
        const DimValue base = dimOfAst(*operands.front(), C, env, K);
        if (base.isListing)
            return rejectListingDimRule(n, op, C, K, out);
        DimVector acc = base.vec;
        for (const ParamBinding& p : readPositionalParams(n, *sig)) {
            const auto it = env.bound.find(p.key);
            const DimVector var = (it != env.bound.end()) ? it->second.vec
                                                          : DimVector{{p.key, ::bucle::sem::Rational(1)}};
            // A bound must match what is integrated over, or the integral is
            // between two incomparable places.
            if (p.value) {
                const DimValue lo = dimOfAst(*p.value, C, env, K);
                requireEqual(n, lo, dimScalar(var), "an '@integrate' bound", C, K);
            }
            if (p.upper) {
                const DimValue hi = dimOfAst(*p.upper, C, env, K);
                requireEqual(n, hi, dimScalar(var), "an '@integrate' bound", C, K);
            }
            acc = dimMul(acc, var);
        }
        out = dimScalar(acc);
        return true;
    }

    if (op == "limit" || op == "series") {
        const DimValue base = dimOfAst(*operands.front(), C, env, K);
        if (base.isListing)
            return rejectListingDimRule(n, op, C, K, out);
        const std::vector<ParamBinding> points = readPositionalParams(n, *sig);
        if (points.size() != 1 || !points.front().value) return false;

        const ParamBinding& point = points.front();
        const auto it = env.bound.find(point.key);
        const DimValue variable =
            it != env.bound.end()
                ? it->second
                : dimScalar({{point.key, ::bucle::sem::Rational(1)}});
        const DimValue actual = dimOfAst(*point.value, C, env, K);
        requireEqual(*point.value, actual, variable,
                     "'@" + op + "[" + point.key + " = ...]'", C, K);
        out = base;
        return true;
    }

    // Solving an equation for `x` produces something with `x`'s dimension,
    // whatever the equation looks like — which is why this rule holds even while
    // `@solve` itself is stubbed.
    if (op == "solve") {
        for (std::size_t i = 0; i < operands.size(); ++i)
            (void)dimOfAst(*operands[i], C, env, K);
        const std::vector<ParamBinding> positional = readPositionalParams(n, *sig);
        if (positional.size() == 1) {
            const auto it = env.bound.find(positional.front().key);
            out = (it != env.bound.end())
                      ? it->second
                      : dimScalar({{positional.front().key, ::bucle::sem::Rational(1)}});
            return true;
        }
        // A system yields a listing, one component per unknown.
        DimValue g;
        g.isListing = true;
        for (const ParamBinding& p : positional) {
            const auto it = env.bound.find(p.key);
            g.parts.push_back(it != env.bound.end()
                                  ? it->second
                                  : dimScalar({{p.key, ::bucle::sem::Rational(1)}}));
        }
        out = g;
        return true;
    }

    // `@select` visits EVERY branch, and the condition none of them. At
    // definition time the selector formal has no value, so no branch can be
    // decided — and checking all of them is strictly stronger than what any one
    // call site would have proved. The branches must agree, since one expression
    // is what the operator returns.
    if (op == "select") {
        const std::size_t count = operands.size();
        const bool hasDefault = (count % 2u) == 1u;
        std::vector<DimValue> branches;
        for (std::size_t i = 1; i < count; i += 2)
            branches.push_back(dimOfAst(*operands[i], C, env, K));
        if (hasDefault) branches.push_back(dimOfAst(*operands[count - 1], C, env, K));
        if (branches.empty()) return false;
        for (std::size_t i = 1; i < branches.size(); ++i)
            requireEqual(n, branches[i], branches.front(),
                         "a branch choice in '@select'", C, K);
        out = branches.front();
        return true;
    }

    // `@replace(e, pattern == replacement)`: the result is `e`'s, and each rule
    // must swap something for something of its own dimension.
    if (op == "replace") {
        out = dimOfAst(*operands.front(), C, env, K);
        for (std::size_t i = 1; i < operands.size(); ++i)
            (void)dimOfAst(*operands[i], C, env, K);
        return true;
    }

    // Coefficient extraction divides out each requested symbol power. The
    // exact-expression operator has no elementwise listing law, so neither does
    // its dimension rule.
    if (op == "coefficient") {
        const DimValue base = dimOfAst(*operands.front(), C, env, K);
        if (base.isListing)
            return rejectListingDimRule(n, op, C, K, out);
        DimVector acc = base.vec;
        for (const ParamBinding& p : readPositionalParams(n, *sig)) {
            int power = 1;
            if (!readColonCount(p, n, C, "coefficient", "power", power)) return false;
            const auto it = env.bound.find(p.key);
            const DimVector var = (it != env.bound.end()) ? it->second.vec
                                                          : DimVector{{p.key, ::bucle::sem::Rational(1)}};
            acc = dimDiv(acc, dimPow(var, ::bucle::sem::Rational(power)));
        }
        out = dimScalar(acc);
        return true;
    }

    if (op == "table" || op == "sum" || op == "product") {
        std::vector<IndexRange> ranges;
        if (!readDimIndexRanges(n, *sig, op, C, env, K, ranges)) {
            out = dimNone();
            return true;
        }

        std::vector<DimValue> elements;
        if (ranges.empty()) {
            if (op == "table") {
                K.failed = true;
                C.error(n, "'@table' needs a compile-time index range while "
                           "'@dimcheck' checks it");
                out = dimNone();
                return true;
            }
            const DimValue listing = dimOfAst(*operands.front(), C, env, K);
            if (!listing.isListing) {
                K.failed = true;
                C.error(n, "'@" + op + "' without an index needs a listing "
                           "while '@dimcheck' checks it");
                out = dimNone();
                return true;
            }
            elements = listing.parts;
        } else {
            int budget = kMaxListingElements;
            if (!buildDimTableElements(n, *operands.front(), ranges, 0,
                                       /*nest=*/op == "table", C, env, K,
                                       budget, elements)) {
                out = dimNone();
                return true;
            }
        }

        if (op == "table") {
            out.isListing = true;
            out.parts = std::move(elements);
            return true;
        }

        for (const DimValue& element : elements)
            if (element.isListing)
                return rejectListingDimRule(n, op, C, K, out);

        if (elements.empty()) {
            out = dimNone();
            return true;
        }
        if (op == "sum") {
            for (std::size_t i = 1; i < elements.size(); ++i)
                requireEqual(n, elements[i], elements.front(),
                             "'@sum'", C, K);
            out = elements.front();
            return true;
        }

        DimVector product;
        for (const DimValue& element : elements)
            product = dimMul(product, element.vec);
        out = dimScalar(product);
        return true;
    }

    if (op == "part") {
        std::vector<const BaseASTNode*> indices;
        for (std::size_t i = 1; i < operands.size(); ++i)
            indices.push_back(operands[i]);
        (void)selectDimPart(n, indices,
                            dimOfAst(*operands.front(), C, env, K),
                            C, env, K, out);
        return true;
    }

    return false;   // no rule: the caller reports it
}

// BUCHAR/3-23: fold a helper's body at the argument dimensions, or, with no
// arguments, with its formals as generators of their own.
DimValue foldDimHelper(const BaseASTNode& at, const std::string& name,
                       const DimHelper& helper, const std::vector<DimValue>* args,
                       VM& C, DimEnv& env, DimCheck& K) {
    if (args && args->size() != helper.formals.size()) {
        K.failed = true;
        C.error(at, "'" + name + "' expects " + std::to_string(helper.formals.size()) +
                    " argument(s), got " + std::to_string(args->size()));
        return dimNone();
    }
    if (!helper.body) return dimNone();
    DimEnv frame = helper.frame;
    frame.inlining = env.inlining;
    for (std::size_t i = 0; i < helper.formals.size(); ++i) {
        const std::string& formal = helper.formals[i];
        frame.helpers.erase(formal);
        frame.bound[formal] = args ? (*args)[i]
                                   : dimScalar({{formal, ::bucle::sem::Rational(1)}});
    }
    return dimOfAst(*helper.body, C, frame, K);
}

DimValue dimOfAst(const BaseASTNode& n, VM& C, DimEnv& env, DimCheck& K) {
    const std::string kind = nodeTypeName(n);

    if (kind == "NumberLiteralASTNode") return dimNone();

    if (kind == "IdentifierASTNode") {
        const std::string name = scalarOf(n, "name");
        const auto it = env.bound.find(name);
        if (it != env.bound.end()) return it->second;
        const auto hit = env.helpers.find(name);
        if (hit != env.helpers.end())
            return foldDimHelper(n, name, *hit->second, nullptr, C, env, K);
        // Not bound: a free generator of its own. This is the automatic
        // collection the surface promises — a formal, a body binding, or a name
        // captured from an enclosing scope all become basis elements without
        // being declared, and only the RELATIONS between them have to be stated.
        return dimScalar({{name, ::bucle::sem::Rational(1)}});
    }

    if (kind == "ListingLiteralASTNode") {
        DimValue d;
        d.isListing = true;
        for (const BaseASTNode* e = childOf(n, "ELEMENTS"); e; e = childOf(*e, "NEXT"))
            if (const BaseASTNode* item = childOf(*e, "ITEM"))
                d.parts.push_back(dimOfAst(*item, C, env, K));
        return d;
    }

    if (kind == "UnaryOpASTNode") {
        const BaseASTNode* operand = childOf(n, "OPERAND");
        return operand ? dimOfAst(*operand, C, env, K) : dimNone();
    }

    if (kind == "BinaryOpASTNode") {
        const BaseASTNode* lhsNode = childOf(n, "LHS");
        const BaseASTNode* rhsNode = childOf(n, "RHS");
        if (!lhsNode || !rhsNode) return dimNone();
        const std::string op = scalarOf(n, "op");
        const DimValue l = dimOfAst(*lhsNode, C, env, K);

        if (op == "^") {
            // A dimensionless base takes any exponent, including a symbolic one:
            // `exp(x)^y` is fine and asks nothing of the exponent's value. A
            // DIMENSIONED base does not — the result's exponents depend on the
            // number, so it has to be one.
            const DimValue r = dimOfAst(*rhsNode, C, env, K);
            requireDimensionless(*rhsNode, r, "an exponent", C, K);
            if (l.vec.empty()) return dimNone();
            ::bucle::sem::Rational e;
            if (!readRationalExponent(*rhsNode, C, env, e)) {
                K.failed = true;
                C.error(n, "raising " + dimStrFormal(l.vec) + " to a power needs "
                           "the exponent to be a compile-time rational number, "
                           "because the result's dimension depends on it");
                return dimNone();
            }
            return dimScalar(dimPow(l.vec, e));
        }

        const DimValue r = dimOfAst(*rhsNode, C, env, K);
        if (op == "*") return dimScalar(dimMul(l.vec, r.vec));
        if (op == "/") return dimScalar(dimDiv(l.vec, r.vec));
        if (op == "+" || op == "-") {
            requireEqual(n, l, r, "'" + op + "'", C, K);
            return l;
        }
        if (op == "==") {
            requireEqual(n, l, r, "'=='", C, K);
            return l;
        }
        return dimNone();
    }

    if (kind == "SubscriptASTNode") {
        const BaseASTNode* object = childOf(n, "OBJECT");
        if (!object) return dimNone();
        std::vector<const BaseASTNode*> indices;
        for (const BaseASTNode* s = childOf(n, "INDICES"); s; s = childOf(*s, "NEXT")) {
            if (const BaseASTNode* item = childOf(*s, "ITEM"))
                indices.push_back(item);
        }
        DimValue selected;
        (void)selectDimPart(n, indices, dimOfAst(*object, C, env, K),
                            C, env, K, selected);
        return selected;
    }

    if (kind == "SymbolicASTNode") {
        DimValue out;
        if (dimOfSymbolic(n, C, env, K, out)) return out;
        K.failed = true;
        C.error(n, "'@" + scalarOf(n, "operation_name") + "' carries no dimension "
                   "rule, so '@dimcheck' cannot check a body that uses it");
        return dimNone();
    }

    if (kind == "CallASTNode" || kind == "MemberExprASTNode") {
        SymbolicCallSite call;
        if (!readSymbolicCallSite(n, env.scope, call)) return dimNone();
        const std::string& name = call.name;

        // Arguments hang off VALUE, not ITEM — an argument link also carries an
        // optional NAME, which is what makes a call's chain a different shape
        // from a listing's or a statement list's. Reading the wrong field is
        // silent: it yields no arguments at all, the formals stay unbound, and
        // the recipe is then checked against its own formal names instead of the
        // caller's, which looks like a dimensional error in the callee.
        std::vector<DimValue> args;
        std::vector<const BaseASTNode*> argNodes;
        for (const BaseASTNode* a = call.arguments; a; a = childOf(*a, "NEXT")) {
            const BaseASTNode* value = childOf(*a, "VALUE");
            if (!value) continue;
            argNodes.push_back(value);
            args.push_back(dimOfAst(*value, C, env, K));
        }

        if (call.renderedName == name) {
            const auto hit = env.helpers.find(name);
            if (hit != env.helpers.end())
                return foldDimHelper(n, name, *hit->second, &args, C, env, K);
        }

        // A recipe calling a recipe, or an `expr`: inline its relations,
        // instantiated at these argument dimensions. Doing it structurally is
        // what makes a layered library checkable — a requirement inside the
        // callee surfaces as a requirement on the caller's axioms.
        if (const DeriveDecl* dv = lookupDerive(call.lookupScope, name)) {
            std::vector<DimValue> produced;
            if (!dimOfBody(n, name, dv->body(), dv->formals, dv->outputs, dv->scope,
                           args, C, env, K, produced))
                return dimNone();
            if (produced.size() == 1) return produced.front();
            DimValue g;
            g.isListing = true;
            g.parts = produced;
            return g;
        }
        bool ambiguous = false;
        if (const SymbolicDecl* sd = lookupSymbolic(call.lookupScope, name, ambiguous)) {
            std::vector<DimValue> produced;
            if (!dimOfBody(n, name, sd->body(), sd->formals, {}, sd->scope,
                           args, C, env, K, produced))
                return dimNone();
            return produced.empty() ? dimNone() : produced.front();
        }

        if (mathFnsRequiringDimensionless().count(name)) {
            for (std::size_t i = 0; i < args.size(); ++i)
                requireDimensionless(*argNodes[i], args[i],
                                     "the argument of '" + name + "'", C, K);
            return dimNone();
        }
        // BUCHAR/9-1. `atan2` requires its operands to AGREE rather than each to
        // be dimensionless, because only their ratio has to cancel - the same
        // rule `abs`, `min` and `max` carry below, and the concrete check in
        // json_hooks.cpp applies the same test at a materialization site (P6).
        // It differs from those three in the result: they hand back their
        // operands' dimension, an angle in radians has none.
        if (mathFnRequiresEqualDimensions(name) && args.size() == 2) {
            // `requireEqual` prepends "the operands of", so the subject passed
            // here is the bare name: "the operands of 'atan2' must have the same
            // dimension". The three callers below read "the operands of the
            // arguments of 'abs'" instead, which predates this and is theirs.
            requireEqual(n, args[1], args[0], "'" + name + "'", C, K);
            return dimNone();
        }
        // `sqrt` halves the exponents, which is the one builtin that transforms
        // a dimension rather than requiring one.
        if (name == "sqrt" && args.size() == 1)
            return dimScalar(dimPow(args.front().vec, ::bucle::sem::Rational(1, 2)));
        // BUCHAR/2-1: the squared magnitude squares it, as the concrete check in
        // json_hooks.cpp types it; `norm` is a magnitude and keeps it, as `abs`.
        if (name == "abs2" && args.size() == 1)
            return dimScalar(dimPow(args.front().vec, ::bucle::sem::Rational(2)));
        if (name == "norm" && args.size() == 1) return args.front();
        // BUCHAR/3-18: `floor` and `ceil` round a magnitude without changing
        // what it measures, as the concrete check and `expr` inference type it.
        if ((name == "floor" || name == "ceil") && args.size() == 1)
            return args.front();
        if ((name == "abs" || name == "min" || name == "max") && !args.empty()) {
            for (std::size_t i = 1; i < args.size(); ++i)
                requireEqual(n, args[i], args.front(),
                             "the arguments of '" + name + "'", C, K);
            return args.front();
        }
        // An ordinary runtime function: its result has no dimension this stage
        // can know, so it becomes a generator named for the call.
        return dimScalar({{name + "()", ::bucle::sem::Rational(1)}});
    }

    return dimNone();
}

bool dimOfBody(const BaseASTNode& at, const std::string& name,
               const BaseASTNode* body, const std::vector<std::string>& formals,
               const std::vector<std::string>& outputs, const DeclScope* declScope,
               const std::vector<DimValue>& args, VM& C, DimEnv& env, DimCheck& K,
               std::vector<DimValue>& produced) {
    if (std::find(env.inlining.begin(), env.inlining.end(), name) != env.inlining.end()) {
        K.failed = true;
        C.error(at, "'" + name + "' is defined in terms of itself, so '@dimcheck' "
                    "cannot fold its dimensions");
        return false;
    }
    if (!body) return false;
    if (!args.empty() && args.size() != formals.size()) {
        K.failed = true;
        C.error(at, "'" + name + "' expects " + std::to_string(formals.size()) +
                    " argument(s), got " + std::to_string(args.size()));
        return false;
    }

    // The frame, resolved where the recipe was WRITTEN — `runDerive`'s lexical
    // rule, for its reason: a caller's names must not capture a recipe's free
    // symbols, across a module boundary as within one file.
    DimEnv frame;
    frame.scope = declScope ? declScope : env.scope;
    frame.inlining = env.inlining;
    frame.constants = env.constants;
    frame.inlining.push_back(name);
    for (std::size_t i = 0; i < formals.size(); ++i) {
        frame.bound[formals[i]] =
            args.empty() ? dimScalar({{formals[i], ::bucle::sem::Rational(1)}})
                         : args[i];
    }

    // A single-expression body (an `expr`) rather than a binding list.
    if (!isNodeType(*body, "SequenceItemASTNode") && !isNodeType(*body, "StmtItemASTNode")) {
        produced.push_back(dimOfAst(*body, C, frame, K));
        return true;
    }

    std::map<std::string, DimValue> bindings;
    for (const BaseASTNode* link = body; link; link = childOf(*link, "NEXT")) {
        const BaseASTNode* item = childOf(*link, "ITEM");
        if (!item) continue;
        // `@dimcheck` standing inside the body it checks: skipped, not folded.
        // It is the request, not part of the recipe.
        if (isNodeType(*item, "SymbolicASTNode")) continue;
        // BUCHAR/3-24: a body group folds its callee at the argument dimensions,
        // as a single binding calling the same recipe does, and binds each target
        // to one output. Left unread, every target was a free generator.
        if (isNodeType(*item, "ExpressionGroupDeclASTNode")) {
            std::vector<const BaseASTNode*> targets;
            SymbolicCallSite callSite;
            const DeriveDecl* callee = readBodyGroup(*item, frame.scope, C, targets, callSite);
            if (!callee) {
                K.failed = true;
                return false;
            }
            std::vector<DimValue> groupArgs;
            for (const BaseASTNode* a = callSite.arguments; a; a = childOf(*a, "NEXT"))
                if (const BaseASTNode* v = childOf(*a, "VALUE"))
                    groupArgs.push_back(dimOfAst(*v, C, frame, K));
            std::vector<DimValue> outs;
            if (!dimOfBody(*childOf(*item, "BODY"), callSite.name, callee->body(),
                           callee->formals, callee->outputs, callee->scope, groupArgs,
                           C, frame, K, outs))
                outs.assign(targets.size(), dimNone());
            for (std::size_t i = 0; i < targets.size() && i < outs.size(); ++i) {
                const std::string local = declaredName(*targets[i]);
                if (local.empty()) continue;
                frame.helpers.erase(local);
                frame.bound[local] = outs[i];
                bindings[local] = outs[i];
            }
            continue;
        }
        if (!isNodeType(*item, "ExpressionDeclASTNode")) continue;
        const std::string local = declaredName(*item);
        const BaseASTNode* value = childOf(*item, "BODY");
        if (local.empty() || !value) continue;
        // BUCHAR/3-23: a helper is folded where it is applied, not here.
        if (childOf(*item, "FORMALS")) {
            auto helper = std::make_shared<DimHelper>();
            helper->body = value;
            for (const BaseASTNode* f = childOf(*item, "FORMALS"); f; f = childOf(*f, "NEXT"))
                helper->formals.push_back(scalarOf(*f, "name"));
            frame.bound.erase(local);
            bindings.erase(local);
            helper->frame = frame;
            frame.helpers[local] = std::move(helper);
            continue;
        }
        const DimValue d = dimOfAst(*value, C, frame, K);
        frame.helpers.erase(local);
        frame.bound[local] = d;
        bindings[local] = d;
    }

    if (outputs.empty()) {
        for (const auto& [n2, d] : bindings) { (void)n2; produced.push_back(d); }
        return true;
    }
    for (const std::string& out : outputs) {
        const auto it = bindings.find(out);
        if (it == bindings.end()) return false;   // runDerive reports this one
        produced.push_back(it->second);
    }
    return true;
}

// Read one bracket entry as a relation. `p = U/x` is `dim(p) / (dim(U)/dim(x))`
// being dimensionless, so it is read as an ordinary expression in the dimension
// domain and the relation is the quotient of the two sides.
bool readDimAxiom(const ParamBinding& p, VM& C, DimEnv& env, DimCheck& K,
                  DimVector& out) {
    // The slot is `RequireEq`, so `validateSymbolic` has already rejected a bare
    // key by the time this runs and a null value cannot reach here.
    if (!p.value) return false;
    const DimValue rhs = dimOfAst(*p.value, C, env, K);
    if (rhs.isListing) return false;
    const auto it = env.bound.find(p.key);
    const DimVector lhs = (it != env.bound.end())
                              ? it->second.vec
                              : DimVector{{p.key, ::bucle::sem::Rational(1)}};
    out = dimDiv(lhs, rhs.vec);
    return true;
}

// The operator itself. Reads the recipe, states the axioms, folds the body, and
// either reports what is missing or reports what it derived.
Eval evaluateDimCheck(const BaseASTNode& symNode, const BaseASTNode& operandNode,
                      VM& C, Env& env, VMResult& out) {
    if (!isNodeType(operandNode, "IdentifierASTNode")) {
        C.error(operandNode, "'@dimcheck' takes the name of a 'derive' as its "
                             "operand: write '@dimcheck[...](Legendre)'");
        return Eval::Failed;
    }
    const std::string name = scalarOf(operandNode, "name");
    const DeriveDecl* decl = lookupDerive(env.scope, name);
    if (!decl) {
        C.error(operandNode, "'@dimcheck' needs a 'derive' to check, and '" +
                             name + "' is not one here");
        return Eval::Failed;
    }

    const OperatorSig* sig = findOperator("dimcheck");
    if (!sig) return Eval::Failed;
    const std::vector<ParamBinding> axioms = readPositionalParams(symNode, *sig);

    DimEnv dims;
    dims.scope = decl->scope ? decl->scope : env.scope;
    // Every formal is a generator, collected with no declaration. This is what
    // lets the bracket carry relations alone.
    for (const std::string& formal : decl->formals)
        dims.bound[formal] = dimScalar({{formal, ::bucle::sem::Rational(1)}});

    DimCheck K;
    K.discovery = axioms.empty();

    // The axioms are read in the dimension domain BEFORE the body is folded, so
    // a requirement is always tested against the full set rather than against
    // however much of it happened to be read first.
    for (const ParamBinding& p : axioms) {
        DimVector relation;
        if (!readDimAxiom(p, C, dims, K, relation)) {
            C.error(symNode, "'@dimcheck[" + p.key + " = ...]' must state a "
                             "relation between dimensions, such as "
                             "'" + p.key + " = U/x'");
            return Eval::Failed;
        }
        K.known.add(relation);
    }

    std::vector<DimValue> produced;
    if (!dimOfBody(symNode, name, decl->body(), decl->formals, decl->outputs,
                   decl->scope, {}, C, dims, K, produced))
        return Eval::Failed;
    if (K.failed) return Eval::Failed;

    // The discovery form. It reports rather than rejects, because with no
    // declared generators every requirement is satisfiable — a homogeneous
    // system always admits the zero solution — so there is nothing here that
    // could honestly be called a failure.
    if (K.discovery) {
        std::ostream& sink = std::cout;
        sink << "@dimcheck " << name << ": ";
        if (K.derived.empty()) {
            sink << "no relation required";
        } else {
            sink << "requires";
            for (std::size_t i = 0; i < K.derived.size(); ++i)
                sink << (i ? ", " : " ") << K.derived[i];
        }
        sink << "\n";
        for (std::size_t i = 0; i < decl->outputs.size() && i < produced.size(); ++i) {
            if (produced[i].isListing) continue;
            sink << "@dimcheck " << name << ": " << decl->outputs[i] << " has "
                 << dimStrFormal(produced[i].vec) << "\n";
        }
        sink.flush();
    }

    out = VoidResult{};
    return Eval::Ok;
}

// BUCHAR/1-71: the predefined constants' names, which a range binder may not
// take. Read from the package's value-builtin table, the one list semantics
// refuses every other declaration of those names against.
std::set<std::string> reservedConstantNames() {
    std::set<std::string> names;
    const auto& tables = ::bucle::langs::buchar::sem::get_buchar_semantic_package().tables;
    const auto it = tables.find("valueBuiltins");
    if (it != tables.end() && it->is_object())
        for (const auto& item : it->items()) names.insert(item.key());
    return names;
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
        validateSymbolic(&symNode, reservedConstantNames(), shape);
        if (!shape.empty()) {
            for (const auto& d : shape)
                C.error(d.node ? *d.node : symNode, d.code, d.message);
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

    // `@dimcheck`'s operand is a recipe NAME, not an expression, so it is
    // answered before operand conversion for `@snapshot`'s reason: reading it as
    // a term would make it a free symbol and lose the declaration. Stage 1 only,
    // and not merely by convention — a `derive` body exists nowhere else, since
    // `sweepDeriveDecls` removes every declaration when this stage ends.
    if (opName == "dimcheck") {
        if (C.stage != Stage::Untyped) return Eval::Failed;
        return evaluateDimCheck(symNode, *operands.front(), C, env, out);
    }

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
        return evaluateLog(symNode, *operands.front(), C, env, out);
    }

    // The persistence operators are answered before the operand is read as a
    // term, for two different reasons. `@load`'s operands are arguments rather
    // than the thing being loaded, so there is no single operand to convert.
    // `@snapshot`/`@save` must inspect their operand *node* — a bare name is a
    // declaration reference and supplies the formals — before converting it.
    // All three are stage 1 only, on the same reasoning as `@log`: they are
    // observable, so when they run is part of what they mean.
    if (opName == "load") {
        if (C.stage != Stage::Untyped) return Eval::Failed;
        return evaluateLoad(symNode, operands, C, env, out);
    }

    if (opName == "snapshot" || opName == "save") {
        if (C.stage != Stage::Untyped) return Eval::Failed;
        TermPtr term;
        if (!performSnapshot(symNode, *operands.front(), opName, C, env, term))
            return Eval::Failed;
        // The whole difference between the two operators, in two lines: one
        // keeps what it saved, the other throws it away.
        if (opName == "save") out = VoidResult{};
        else                  out = AlgebraicResult{ term };
        return Eval::Ok;
    }

    // `@select` is answered before the operands are read as terms, and for a
    // sharper reason than the folds below: its odd-numbered operands are
    // CONDITIONS, and a condition is a comparison that `termFromAst` refuses in an
    // ordinary position. Reading them eagerly would report the `==` diagnostic
    // instead of deciding the branch.
    //
    // Only the taken branch is converted. That is what lets an untaken branch hold
    // something the evaluator would decline, which is the point of a conditional.
    if (opName == "select") {
        const std::size_t n = operands.size();
        const bool hasDefault = (n % 2u) == 1u;
        const std::size_t pairs = n / 2u;

        for (std::size_t i = 0; i < pairs; ++i) {
            bool taken = false;
            const Eval decided = readSelectCondition(*operands[2 * i], C, env, taken);
            // Deferred propagates: the whole selection waits, because a later
            // condition cannot be reached without settling this one first.
            if (decided != Eval::Ok) return decided;
            if (!taken) continue;
            const TermPtr value = termFromAst(*operands[2 * i + 1], C, env,
                                             Position::Value);
            if (!value) return Eval::Failed;
            out = AlgebraicResult{ value };
            return Eval::Ok;
        }

        if (!hasDefault) {
            C.error(symNode, "B0091", "no '@select' condition held and there is no default; "
                             "add a final operand to stand for the remaining case");
            return Eval::Failed;
        }
        const TermPtr fallback = termFromAst(*operands[n - 1], C, env,
                                            Position::Value);
        if (!fallback) return Eval::Failed;
        out = AlgebraicResult{ fallback };
        return Eval::Ok;
    }

    // `@table`, `@sum` and `@product` are answered BEFORE the operand is read as
    // a term, and that ordering is the whole mechanism rather than an
    // optimisation: their operand mentions the index, which has no meaning until
    // this operator binds it. Reading it eagerly here would resolve the index as
    // a free symbol — or worse, inline a same-named declaration — and the
    // binding below would then have nothing left to bind.
    if (opName == "table" || opName == "sum" || opName == "product") {
        const OperatorSig* sig = findOperator(opName);
        if (!sig) return Eval::Failed;

        std::vector<IndexRange> ranges;
        if (!readIndexRanges(symNode, *sig, opName, C, env, ranges))
            return Eval::Failed;

        // No indices: the folds read an existing listing instead of building
        // one, which is what lets a `@table` result be summed without naming its
        // index a second time. `@table` itself has no such form — a table with
        // nothing to range over is just its own operand.
        if (ranges.empty()) {
            if (opName == "table") {
                C.error(symNode, "'@table' needs at least one index: write "
                                 "'@table[i = a..b](...)'");
                return Eval::Failed;
            }
            const TermPtr listing =
                termFromAst(*operands.front(), C, env, Position::Reference);
            if (!listing) return Eval::Failed;
            if (isUndefined(listing)) {
                out = AlgebraicResult{ listing };
                return Eval::Ok;
            }
            if (!isListing(listing)) {
                C.error(symNode, "'@" + opName + "' without an index expects a "
                                 "listing, but '" + renderText(listing) +
                                 "' is a single expression; add an index range "
                                 "'@" + opName + "[i = a..b](...)' to build one");
                return Eval::Failed;
            }
            std::vector<TermPtr> elements = listing->args;
            // The identity of the fold, so an empty listing has the answer its
            // algebra says it has rather than a diagnostic: sum {} is 0 and
            // product {} is 1. That is what keeps a functional assembled from a
            // possibly-empty set of contributions from needing a special case.
            if (elements.empty())
                out = AlgebraicResult{ makeNum(opName == "sum" ? 0.0 : 1.0) };
            else
                out = AlgebraicResult{ simplify(opName == "sum"
                                                    ? makeAdd(std::move(elements))
                                                    : makeMul(std::move(elements))) };
            return Eval::Ok;
        }

        int budget = kMaxListingElements;
        std::vector<TermPtr> elements;
        if (!buildTableElements(symNode, *operands.front(), ranges, 0,
                                /*nest=*/opName == "table", C, env, budget,
                                elements))
            return Eval::Failed;

        if (opName == "table") {
            out = AlgebraicResult{ makeListing(std::move(elements)) };
            return Eval::Ok;
        }
        if (elements.empty())
            out = AlgebraicResult{ makeNum(opName == "sum" ? 0.0 : 1.0) };
        else
            out = AlgebraicResult{ simplify(opName == "sum"
                                                ? makeAdd(std::move(elements))
                                                : makeMul(std::move(elements))) };
        return Eval::Ok;
    }

    // `@solve` is answered BEFORE the operand is read as a term, and that
    // ordering is the mechanism rather than a preference: the conversion below
    // rejects `==`, which is the spelling half its operands arrive in. Reading
    // them here is also what lets every operand be an operand ROOT, so each
    // equation of a system may be a bare declaration name.
    if (opName == "solve") {
        std::vector<std::string> unknowns;
        bool shaped = false;
        switch (readSolveUnknowns(symNode, C, env, unknowns, shaped)) {
            case Eval::Failed:   return Eval::Failed;
            case Eval::Deferred: return Eval::Deferred;
            case Eval::Ok:       break;
        }

        std::vector<TermPtr> equations;
        for (const BaseASTNode* operandNode : operands) {
            const TermPtr equation =
                equationFromAst(*operandNode, C, env, /*nested=*/false);
            if (!equation) return Eval::Failed;
            collectEquations(equation, equations);
        }
        for (const TermPtr& equation : equations) {
            if (!isUndefined(equation)) continue;
            out = AlgebraicResult{ equation };
            return Eval::Ok;
        }

        // THE ONE DIAGNOSTIC THAT DIVERGES FROM PRECEDENT. `@substitute` and
        // `@collect` settled on "a name that binds nothing does nothing"
        // (DG-3-E3), because whether a name occurs is a computed property of the
        // operand rather than a statement of intent. For `@solve` that rule is a
        // silent wrong answer: an unknown absent from the system has no
        // solution, and answering anything at all would be inventing one. It is
        // also exactly what `@solve[V](E)` looks like when the writer meant the
        // listing, so the message names that repair.
        std::set<std::string> symbols;
        std::set<std::string> callNames;
        for (const TermPtr& equation : equations) {
            collectSymbols(equation, symbols);
            collectCallNames(equation, callNames);
        }
        for (const auto& unknown : unknowns) {
            if (symbols.count(unknown) != 0) continue;
            const std::string tail =
                callNames.count(unknown) != 0
                    ? ": it occurs only as the function '" + unknown +
                      "(...)', and this operator solves for symbols, not calls"
                    : ". If '" + unknown + "' names a listing of unknowns, write "
                      "'@solve[wrt = " + unknown + "(...)](...)'";
            C.error(symNode, "B0089", "'@solve' cannot solve for '" + unknown +
                             "': it does not occur in the equations" + tail);
            return Eval::Failed;
        }

        std::vector<Solution> solutions;
        std::string error;
        if (!solveSystem(equations, unknowns, solutions, error)) {
            C.error(symNode, "B0105", "'@solve' cannot solve this: " + error);
            return Eval::Failed;
        }

        // The result law, DG-3-S(b), and it is DG-3-Q's law with `branches` in
        // the place `operand` holds for `@d`:
        //
        //     shape(result) = shape(branches) (x) shape(wrt)
        //
        // Both degeneracies drop their level, so a single unknown with a single
        // solution is a scalar, a quadratic in one unknown is a listing of two
        // roots, and a square system is a listing of values in the order the
        // unknowns were written.
        const auto branchTerm = [&](const Solution& solution) -> TermPtr {
            if (!shaped) return solution.front();
            return makeListing(std::vector<TermPtr>(solution.begin(),
                                                    solution.end()));
        };

        if (solutions.size() == 1) {
            out = AlgebraicResult{ branchTerm(solutions.front()) };
        } else {
            std::vector<TermPtr> branches;
            branches.reserve(solutions.size());
            for (const Solution& solution : solutions)
                branches.push_back(branchTerm(solution));
            out = AlgebraicResult{ makeListing(std::move(branches)) };
        }
        return Eval::Ok;
    }

    // The operand root is the one place a bare declaration name means the
    // expression itself: `@d[x](energy)` is the operator binding energy's formal.
    const TermPtr operand =
        termFromAst(*operands.front(), C, env, Position::Reference);
    if (!operand) return Eval::Failed;
    if (isUndefined(operand) && opName != "text" && opName != "latex") {
        out = AlgebraicResult{ operand };
        return Eval::Ok;
    }

    if (opName == "length") {
        // Two sequence sorts, one question (BUCHAR/3-5). `@length` was already
        // "how many elements", and a string's characters are elements in the
        // only sense the operator has ever meant -- so this is an extension of
        // one row rather than a second operator that would have to be kept in
        // step with it.
        if (isStr(operand)) {
            out = AlgebraicResult{
                makeNum(static_cast<double>(operand->name.size())) };
            return Eval::Ok;
        }
        if (!isListing(operand)) {
            C.error(symNode, "'@length' expects a listing or a compile-time "
                             "string, but '" + renderText(operand) +
                             "' is a single expression");
            return Eval::Failed;
        }
        out = AlgebraicResult{ makeNum(static_cast<double>(operand->args.size())) };
        return Eval::Ok;
    }

    // `@slice[chars = a..b](s)` -- a CLOSED range of characters (DG-5-W), so
    // `1..3` is three of them. The bounds are read through the same
    // `SymbolicParamASTNode` range fields `@table`'s indices use, which is what
    // keeps one reading of `..` in the language rather than two.
    if (opName == "slice") {
        if (!isStr(operand)) {
            C.error(symNode, "'@slice' expects a compile-time string, but '" +
                             renderText(operand) + "' is not one");
            return Eval::Failed;
        }
        const ParamBinding* at = nullptr;
        const std::vector<ParamBinding> params = readParams(symNode);
        for (const auto& p : params)
            if (p.key == "chars") at = &p;
        if (!at || !at->isRange || !at->value || !at->upper) {
            C.error(symNode, "'@slice' needs a closed character range: write "
                             "'@slice[chars = a..b](s)'");
            return Eval::Failed;
        }

        const std::string& text = operand->name;
        std::size_t lo = 0;
        std::size_t hi = 0;
        if (!readSliceBound(*at->value, symNode, C, env, "lower", text.size(), lo))
            return Eval::Failed;
        if (!readSliceBound(*at->upper, symNode, C, env, "upper", text.size(), hi))
            return Eval::Failed;
        if (hi < lo) {
            C.error(symNode, "'@slice' has an empty range: the upper bound " +
                             std::to_string(hi) + " is below the lower bound " +
                             std::to_string(lo) + ", and '..' is a closed range "
                             "that counts upwards");
            return Eval::Failed;
        }
        // CLOSED, so the count is hi - lo + 1 and the upper bound is INCLUDED.
        // Copying Python's half-open reading here would silently contradict
        // DG-5-W, which every other '..' in BUCHAR already obeys.
        out = AlgebraicResult{ makeStr(text.substr(lo, hi - lo + 1)) };
        return Eval::Ok;
    }

    if (opName == "part") {
        TermPtr current = operand;
        for (std::size_t i = 1; i < operands.size(); ++i) {
            // One character, as a string of length 1 -- NOT a character code.
            // A number would make `@part` sort-changing on this operand and
            // `@log(@part(s, 0))` print `98` for "b"; keeping the sort closed
            // under selection is what lets a slice, a part and a join compose.
            if (isStr(current)) {
                std::size_t index = 0;
                if (!readPartIndex(*operands[i], symNode, C, env,
                                   "string", "character",
                                   current->name.size(), index))
                    return Eval::Failed;
                current = makeStr(current->name.substr(index, 1));
                continue;
            }
            if (!isListing(current)) {
                C.error(symNode, "B0094", "'@part' has more indices than the listing has "
                                 "levels: '" + renderText(current) +
                                 "' is a single expression, not a listing");
                return Eval::Failed;
            }
            std::size_t index = 0;
            if (!readPartIndex(*operands[i], symNode, C, env,
                               "listing", "element",
                               current->args.size(), index))
                return Eval::Failed;
            current = current->args[index];
        }
        // The result may itself be a listing — `@part(J, 0)` is a row of a
        // Jacobian — which is legal inside the VM and refused only if it is what
        // the whole operator chain ends up materialising. That refusal belongs to
        // materialize(), not here.
        out = AlgebraicResult{ current };
        return Eval::Ok;
    }

    // The two faces of the 3-2F decision layer, and the only difference between
    // them is whether the answer is chosen or fixed. `@canonical` always returns
    // the expanded normal form, because deciding equality is what it is for.
    // `@simplify` ranks candidate spellings and returns the one its goal
    // prefers, because preparing an expression for the numerical back end is
    // what *it* is for — and the expanded form is usually the worst of them.
    if (opName == "simplify") {
        out = AlgebraicResult{ simplifyForGoal(operand, readGoal(symNode)) };
        return Eval::Ok;
    }

    if (opName == "canonical") {
        out = AlgebraicResult{ canonicalForm(operand) };
        return Eval::Ok;
    }

    // `@expand` is the same engine again, with atom canonicalisation off:
    // distributing products over sums does not license rewriting the inside of
    // a call, so `@expand((x + y) * sin(a + a))` keeps `sin(a + a)`. That one
    // difference is why it is a separate operator rather than an alias.
    //
    // `form = complex` adds the Cartesian normal form on top of that expansion
    // rather than replacing it (BUCHAR/3-11): Euler first, then the polynomial
    // expansion, then rationalisation of what is left under a bar.
    if (opName == "expand") {
        const bool cartesian = enumParamSpelling(symNode, "form") == "complex";
        out = AlgebraicResult{ cartesian ? complexExpandForm(operand)
                                         : expandedForm(operand) };
        return Eval::Ok;
    }

    // `@expand[form = complex]`'s inverse (BUCHAR/3-11), and the second
    // rewriting operator that can fail.
    //
    // It declines rather than answering `abs(e) * exp(I * arg(e))`, which is
    // true for every `e` and useless: that names the polar form instead of
    // computing it. `@factor` established the shape of a rewriting operator that
    // reports its own scope, and the wording follows it.
    if (opName == "polar") {
        std::string error;
        const TermPtr polar = polarForm(operand, error);
        if (!polar) {
            C.error(symNode, "B0105", error);
            return Eval::Failed;
        }
        out = AlgebraicResult{ polar };
        return Eval::Ok;
    }

    // `@expand`'s named inverse (BUCHAR/3-2K), and the only rewriting operator
    // that can fail.
    //
    // DECLINING IS AN ERROR, not a silent return of the operand. The two are
    // indistinguishable in the result — both hand back what was passed in — so a
    // silent decline would leave the reader unable to tell "this is irreducible"
    // from "this engine does not factor that", which is the difference between a
    // fact about the expression and a fact about the compiler.
    //
    // An operand that is PROVABLY finished is not a decline, and factorForm
    // reports the two separately for that reason: a single monomial is already a
    // product, and a polynomial of total degree at most one has no non-trivial
    // factorisation over any ring. So `@factor(x + y)` succeeds and returns its
    // operand, while `@factor(x^2. + 1.)` is an error.
    //
    // The message states the boundary and names no phase code. A published
    // compiler's user cannot resolve `BUCHAR-3-2K`, and the sentence is worth
    // more without it; the code stays here, where a reader can.
    if (opName == "factor") {
        TermPtr factored;
        if (factorForm(operand, factored) == FactorOutcome::Declined) {
            C.error(symNode,
                    "B0105",
                    "'@factor' found no factorisation of '" + renderText(operand) +
                    "' within the supported scope: numeric content, a common "
                    "monomial factor, univariate square-free and rational-root "
                    "factorisation, and the two-term difference of squares and "
                    "sum or difference of cubes. Full multivariate factorisation "
                    "is permanently out of scope");
            return Eval::Failed;
        }
        out = AlgebraicResult{ factored };
        return Eval::Ok;
    }

    // The quotient structure: two operators that read it and one that creates
    // it (BUCHAR/3-2S). No stage guard, for `@substitute`'s reason — no
    // observable effect and no resolved type, so they are correct in whichever
    // stage reaches them.
    //
    // All three are defined over the SIMPLIFIED form rather than the shape as
    // written, which is the one place they depart from `@substitute`/`@text`.
    // The term algebra builds `a / b` as `a * b^-1` and makeMul does not
    // flatten, so reading the written shape would report NO denominator for
    // `(a/b) * (c/d)` — a wrong answer rather than an honest limitation. The
    // price is stated instead: a numeric divisor has already folded into the
    // coefficient by the time these see it.
    if (opName == "numerator") {
        out = AlgebraicResult{ numeratorOf(operand) };
        return Eval::Ok;
    }

    if (opName == "denominator") {
        out = AlgebraicResult{ denominatorOf(operand) };
        return Eval::Ok;
    }

    if (opName == "together") {
        out = AlgebraicResult{ togetherForm(operand) };
        return Eval::Ok;
    }

    // The two readings of the expanded form: keep every power and group the
    // coefficients, or keep one power and discard the rest.
    if (opName == "collect" || opName == "coefficient") {
        std::vector<ParamBinding> params;
        if (!readSymbolNames(symNode, operand, opName, C, params))
            return Eval::Failed;

        if (opName == "collect") {
            std::vector<std::string> names;
            names.reserve(params.size());
            for (const auto& p : params) names.push_back(p.key);
            out = AlgebraicResult{ collectBySymbols(operand, names) };
            return Eval::Ok;
        }

        std::map<std::string, double> powers;
        for (const auto& p : params) {
            int power = 1;
            if (!readColonCount(p, symNode, C, "coefficient", "power", power))
                return Eval::Failed;
            powers.emplace(p.key, static_cast<double>(power));
        }
        out = AlgebraicResult{ coefficientOf(operand, powers) };
        return Eval::Ok;
    }

    if (opName == "d") {
        const OperatorSig* sig = findOperator(opName);
        if (!sig) return Eval::Failed;

        const std::vector<ParamBinding> positional =
            readPositionalParams(symNode, *sig);
        const BaseASTNode* wrtNode = namedParamValue(symNode, "wrt");

        if (!wrtNode && positional.empty()) {
            C.error(symNode, "B0089", "'@d' needs a variable: write '@d[x](e)' for a "
                             "named one, or '@d[wrt = v](e)' to take it from an "
                             "expression");
            return Eval::Failed;
        }
        // Both spellings at once has no reading. They are not two halves of a
        // mixed partial — they are two ways of saying the same slot — so the
        // combination is refused rather than given an invented order.
        if (wrtNode && !positional.empty()) {
            C.error(symNode, "B0089", "'@d' takes either named variables ('@d[x, y]') or "
                             "'wrt = ...', not both");
            return Eval::Failed;
        }

        // Differentiate `t` by `var`, `order` times, simplifying between orders
        // so the product rule cannot grow the intermediate factorially.
        //
        // `path` is empty for a scalar operand and names the element otherwise.
        // Worth the parameter: without it, one declining equation in a system of
        // nine reports a failure the reader then has to go and find.
        const auto derive = [&](TermPtr t, const std::string& var, int order,
                                const std::string& path) -> TermPtr {
            for (int i = 0; i < order && t; ++i) {
                std::string err;
                t = differentiate(t, var, err);
                if (!t) {
                    C.error(symNode, "B0105", "'@d' cannot differentiate " +
                                     (path.empty() ? std::string()
                                                   : "element " + path + " ") +
                                     "by '" + var + "': " + err);
                    return nullptr;
                }
                t = simplify(t);
            }
            return t;
        };

        if (wrtNode) {
            const TermPtr spec = termFromAst(*wrtNode, C, env, Position::Value);
            if (!spec) return Eval::Failed;

            // THE SILENT-ZERO GUARD, and the reason `wrt` needs a second
            // evaluation time at all. In
            //
            //     expr grad_of_f(v) = @d[wrt = v](f);
            //
            // `v` at declaration time is a free symbol, so differentiating by it
            // returns 0 — no error, no warning, a wrong answer that compiles.
            // The variables cannot be known until a reference supplies them, so
            // the operator waits: the node stays in the template and is
            // evaluated again at each instantiation, with `v` bound.
            if (isUnboundFormal(spec, env)) return Eval::Deferred;

            // A listing of variables is the gradient; a single symbol is an
            // ordinary partial derivative. Deciding on the VALUE rather than on
            // a separate parameter is what makes one surface serve both, and it
            // is why `expr grad(f, v) = @d[wrt = v](f);` is dimension-free: the
            // shape of the answer follows the shape of the argument.
            const std::vector<TermPtr> spec_items =
                isListing(spec) ? spec->args : std::vector<TermPtr>{ spec };

            // Validated up front rather than inside the map, so a `wrt` that is
            // not a variable is reported once instead of once per element of the
            // operand. A NESTED listing of variables has no reading and lands
            // here too: `wrt` is a flat listing, and its elements are variables.
            for (const TermPtr& v : spec_items) {
                if (!v || v->kind != TermKind::Sym) {
                    C.error(symNode, "B0089", "'@d[wrt = ...]' needs a variable or a "
                                     "listing of variables, but '" +
                                     renderText(v) + "' is not a variable");
                    return Eval::Failed;
                }
            }
            if (!checkDerivativeSize(symNode, C, leafCount(operand),
                                     spec_items.size()))
                return Eval::Failed;

            const auto leaf = [&](const TermPtr& e,
                                  const std::string& path) -> TermPtr {
                std::vector<TermPtr> row;
                row.reserve(spec_items.size());
                for (const TermPtr& v : spec_items) {
                    const TermPtr r = derive(e, v->name, 1, path);
                    if (!r) return nullptr;
                    row.push_back(r);
                }
                // The `wrt` SHAPE decides whether a level is added, which is the
                // second half of the law: a single variable leaves the leaf a
                // scalar, so `@d[wrt = x](F)` is F's tangent vector rather than a
                // listing of one-element rows.
                return isListing(spec) ? makeListing(std::move(row))
                                       : row.front();
            };

            const TermPtr result =
                mapListingLeaves(operand, std::string(), leaf);
            if (!result) return Eval::Failed;
            out = AlgebraicResult{ result };
            return Eval::Ok;
        }

        // Read the orders once, before any differentiation. They do not depend
        // on the element, so a malformed one is a single diagnostic rather than
        // one per row.
        std::vector<std::pair<std::string, int>> steps;
        steps.reserve(positional.size());
        for (const auto& p : positional) {
            int order = 1;
            if (!readOrder(p, symNode, C, order)) return Eval::Failed;
            steps.emplace_back(p.key, order);
        }
        if (!checkDerivativeSize(symNode, C, leafCount(operand), 1))
            return Eval::Failed;

        // The positional spelling maps too, and that is the law again with a
        // scalar `wrt`: the result has the operand's shape. Refusing here would
        // make the two surfaces of one operator accept different operands for no
        // gain. Mixed partials still apply left to right, now at each leaf.
        const auto leaf = [&](const TermPtr& e,
                              const std::string& path) -> TermPtr {
            TermPtr t = e;
            for (const auto& s : steps) {
                t = derive(t, s.first, s.second, path);
                if (!t) return nullptr;
            }
            return t;
        };

        const TermPtr result = mapListingLeaves(operand, std::string(), leaf);
        if (!result) return Eval::Failed;
        out = AlgebraicResult{ result };
        return Eval::Ok;
    }

    // `@integrate` (BUCHAR/3-2L, decision gate DG-3-H). The one operator whose
    // parameter may carry a closed range, and the reason `RangeRule::Allowed`
    // exists at all.
    //
    // The variables are applied LEFT TO RIGHT, which is innermost first: it
    // matches both the reading order of `dy dx` and `@d[x:2, y:3]`'s existing
    // convention, so an iterated integral needs no rule of its own to remember.
    if (opName == "integrate") {
        const OperatorSig* sig = findOperator(opName);
        if (!sig) return Eval::Failed;

        const std::vector<ParamBinding> vars = readPositionalParams(symNode, *sig);
        // Validation has already required at least one positional parameter.
        if (vars.empty()) return Eval::Failed;

        // The signature table cannot express "a range, or nothing at all":
        // `RangeRule::Allowed` with `BinderRule::NoneOrEq` also admits
        // `@integrate[x = a]`, which names a bound without saying which end it
        // is. Refusing it here is the only place left to refuse it.
        const bool ranged = vars.front().isRange;
        for (const auto& v : vars) {
            if (!v.isRange && v.binder == "eq") {
                C.error(symNode, "B0089", "'@integrate[" + v.key + " = ...]' needs a "
                                 "range: write '" + v.key + " = a..b' for a "
                                 "definite integral, or a bare '" + v.key +
                                 "' for an indefinite one");
                return Eval::Failed;
            }
            // All bounded or none. The mixed form is meaningful — integrate
            // over one variable definitely and another indefinitely — and
            // unreadable, because nothing in the notation says which result the
            // remaining variable belongs to.
            if (v.isRange != ranged) {
                C.error(symNode, "B0089", "'@integrate' cannot mix bounded and unbounded "
                                 "variables: '" + v.key + "' is written " +
                                 (v.isRange ? "with" : "without") +
                                 " a range while another is not; give every "
                                 "variable a range 'a..b' or none of them");
                return Eval::Failed;
            }
        }

        std::vector<std::string> integrated;
        TermPtr result = operand;
        for (const auto& v : vars) {
            if (std::find(integrated.begin(), integrated.end(), v.key)
                != integrated.end()) {
                C.error(symNode, "B0089", "'@integrate' integrates over '" + v.key +
                                 "' twice; each variable may appear once");
                return Eval::Failed;
            }

            std::string err;
            if (!v.isRange) {
                result = integrateTerm(result, v.key, err);
            } else {
                // The grammar cannot produce a range without both ends.
                if (!v.value || !v.upper) return Eval::Failed;
                // Bounds are read in the site's `env` and in value position, for
                // the reason `@limit`'s point is: a bound may mention the
                // enclosing declaration's formals, but a bare symbolic
                // declaration name would splice a body whose formals this site
                // would capture.
                const TermPtr lower = termFromAst(*v.value, C, env, Position::Value);
                if (!lower) return Eval::Failed;
                const TermPtr upper = termFromAst(*v.upper, C, env, Position::Value);
                if (!upper) return Eval::Failed;

                // A bound may mention a variable integrated LATER — that is what
                // makes an iterated integral over a variable region expressible,
                // and it works unaided because an unresolved identifier becomes
                // the same free Sym the integrand carries. It may not mention one
                // integrated EARLIER: that variable is already gone, and reading
                // it here would silently treat a bound residue as a constant.
                for (const auto& done : integrated) {
                    if (!referencesSymbol(lower, done) &&
                        !referencesSymbol(upper, done)) continue;
                    C.error(symNode, "B0089", "the bounds of '" + v.key + "' mention '" +
                                     done + "', which '@integrate' has already "
                                     "integrated out; the variables are applied "
                                     "left to right, innermost first, so a bound "
                                     "may mention a variable integrated later "
                                     "but never one integrated earlier");
                    return Eval::Failed;
                }
                result = definiteIntegral(result, v.key, lower, upper, err);
            }

            if (!result) {
                C.error(symNode, "B0105", "'@integrate[" + v.key + "]' cannot be "
                                 "computed: " + err);
                return Eval::Failed;
            }
            integrated.push_back(v.key);
        }

        out = AlgebraicResult{ result };
        return Eval::Ok;
    }

    // `@limit` and `@series` share their expansion-point machinery: both take a
    // single `variable = point` parameter, and both read the point in the site's
    // `env` and in value position, for the reason `@substitute`'s spec values
    // are — a point may mention the enclosing declaration's formals, but a bare
    // symbolic-declaration name would splice a body whose formals this site
    // would capture, and that is refused with the existing diagnostic.
    if (opName == "limit" || opName == "series") {
        const OperatorSig* sig = findOperator(opName);
        if (!sig) return Eval::Failed;

        const std::vector<ParamBinding> positional =
            readPositionalParams(symNode, *sig);
        // Validation has already required exactly one positional parameter with
        // an '=' binder, which the grammar cannot produce without a value.
        if (positional.size() != 1 || !positional.front().value) return Eval::Failed;

        const ParamBinding& at = positional.front();
        const TermPtr point = termFromAst(*at.value, C, env, Position::Value);
        if (!point) return Eval::Failed;

        std::string err;

        if (opName == "limit") {
            const TermPtr value = limitAt(operand, at.key, point, err);
            if (!value) {
                C.error(symNode, "B0105", "'@limit[" + at.key + " = " + renderText(point) +
                                 "]' is not determined: " + err);
                return Eval::Failed;
            }
            out = AlgebraicResult{ value };
            return Eval::Ok;
        }

        int order = 0;
        if (!readCountLiteral(namedParamValue(symNode, "order"), symNode, C,
                              "the order in '@series[order = ...]'", order))
            return Eval::Failed;

        const TermPtr value = taylorSeries(operand, at.key, point, order, err);
        if (!value) {
            C.error(symNode, "B0105", "'@series[" + at.key + " = " + renderText(point) +
                             ", order = " + std::to_string(order) +
                             "]' cannot be computed: " + err);
            return Eval::Failed;
        }
        out = AlgebraicResult{ value };
        return Eval::Ok;
    }

    if (opName == "substitute" || opName == "init") {
        // No stage guard, unlike `@log` and the persistence operators: this has
        // no observable effect and needs no resolved type, so it is correct in
        // whichever stage reaches it.
        std::map<std::string, TermPtr> bindings;
        if (!readSubstitutions(symNode, operand, opName, C, env, bindings))
            return Eval::Failed;
        // No implicit simplify. `@substitute[x = R*phi](energy)` keeps the shape
        // the programmer wrote with the subtrees swapped in, and `@simplify`
        // composes over it — the same division of labour `@text` observes.
        const TermPtr substituted = substituteSymbols(operand, bindings);
        if (opName == "substitute") {
            out = AlgebraicResult{ substituted };
            return Eval::Ok;
        }

        const TermPtr folded = simplify(substituted);
        // BUCHAR/3-18: `pi` and `e` stay exact through simplify(), so a value
        // that still holds one is evaluated here with the doubles lowering
        // gives them. Both are reserved, and every binding is already
        // substituted, so a `pi` or `e` left now is the constant. A refusal
        // still quotes the exact form.
        TermPtr value = folded;
        if (!isCompileTimeValue(value)) {
            const std::map<std::string, TermPtr> constants{
                { "pi", makeNum(3.141592653589793238462643383279502884) },
                { "e",  makeNum(2.718281828459045235360287471352662498) },
            };
            value = simplify(substituteSymbols(folded, constants));
        }
        if (!isCompileTimeValue(value)) {
            C.error(symNode, "B0106", "'@init' must fold completely at compile time, but '" +
                             renderText(folded) + "' still requires evaluation");
            return Eval::Failed;
        }
        out = AlgebraicResult{ value };
        return Eval::Ok;
    }

    if (opName == "replace") {
        // No stage guard, for `@substitute`'s reason: no observable effect and
        // no resolved type, so it is correct in whichever stage reaches it.
        std::set<std::string> vars;
        if (!readPatternVariables(symNode, C, vars)) return Eval::Failed;

        if (operands.size() < 2) {
            C.error(symNode, "B0090", "'@replace' needs at least one rewrite rule: write "
                             "'@replace[A](expr, pattern == replacement)'");
            return Eval::Failed;
        }

        std::vector<Rule> rules;
        rules.reserve(operands.size() - 1);
        for (std::size_t i = 1; i < operands.size(); ++i) {
            Rule rule;
            if (!readRewriteRule(*operands[i], vars, C, env, rule))
                return Eval::Failed;
            rules.push_back(std::move(rule));
        }

        // No implicit simplify, on either side of the operator. The subject is
        // matched as written so a pattern meets the shape the programmer sees,
        // and the result is returned as rewritten so `@simplify` composes over
        // `@replace` rather than deciding for it — the same division of labour
        // `@substitute` and `@text` already observe.
        out = AlgebraicResult{ applyRules(operand, rules, vars) };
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

    if (opName == "latex") {
        // Like @text, this is a renderer rather than a rewrite: the programmer
        // chooses explicitly whether @simplify or another transformation runs
        // before it.
        out = TextResult{ renderLatex(operand) };
        return Eval::Ok;
    }

    // Known to the signature table, but this phase does not evaluate it.
    // Deliberately distinct from the "unknown operator" diagnostic: the
    // spelling is right, the capability is not there yet. The message names no
    // list of what *is* evaluated — that list changes every phase, and the set
    // of cases still emitting this diagnostic is the ledger, not the wording.
    C.error(symNode, "symbolic operator '@" + opName +
                     "' is recognised but not supported: its signature is "
                     "declared and its shape is checked, but the compiler has "
                     "no evaluator for it");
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
        const std::string opName = scalarOf(symNode, "operation_name");
        if (!env.textSite.empty()) {
            C.error(symNode, "B0097", "'@" + opName + "' produces no value, so it cannot "
                             "be used as compile-time text inside '@" +
                             env.textSite + "'");
            return nullptr;
        }
        C.error(symNode, "'@" + opName +
                         "' produces no value, so it cannot appear inside a "
                         "symbolic expression");
        return nullptr;
    }

    VMResult r;
    switch (evaluateResult(symNode, C, env, r)) {
        case Eval::Failed:
            return nullptr;
        case Eval::Deferred:
            // Deferring is only meaningful where the node can be left standing,
            // and inside a term there is nothing to leave it in. The reason is
            // the STAGE rather than the shape: a deferred operator runs after
            // type resolution, and everything here runs before it.
            if (!env.textSite.empty()) {
                C.error(symNode, "'@" + env.textSite + "' cannot render '@" +
                                 scalarOf(symNode, "operation_name") +
                                 "' here: that operator is evaluated after type "
                                 "resolution, while '@" + env.textSite +
                                 "' runs before it; use '@text[mode=plain]', or "
                                 "bind the quantity to a declaration and use that");
                return nullptr;
            }
            C.error(symNode, "'@" + scalarOf(symNode, "operation_name") +
                             "' is evaluated after type resolution, so it cannot "
                             "appear inside a symbolic expression, which is read "
                             "before it");
            return nullptr;
        case Eval::Ok:
            break;
    }
    if (const auto* alg = std::get_if<AlgebraicResult>(&r)) return alg->term;
    // BUCHAR/3-5: a rendered string is a term. This is the seam that lets
    // `@log(@text(e))` inside a retained `derive` body work with no reader of
    // its own -- the operator renders, the result becomes a Str, and the join
    // above treats it exactly as a written literal.
    if (const auto* tx = std::get_if<TextResult>(&r)) return makeStr(tx->text);
    if (!env.textSite.empty()) {
        C.error(symNode, "'@" + scalarOf(symNode, "operation_name") +
                         "' produces " + std::string(alternativeName(r)) +
                         ", not compile-time text; wrap it in '@text(...)'");
        return nullptr;
    }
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
    LeaveStanding,  // failed, or deferred to the other stage
    // Deliberately postponed to INSTANTIATION: the node stays in the template
    // body and is marked, so the "no @ node reaches semantic analysis"
    // assertion can tell an intended survivor from one the VM simply lost.
    // Distinct from LeaveStanding because that also means "failed", and marking
    // a failure as legitimate is exactly how a defect would hide.
    Defer
};

struct RewriteOutcome {
    Rewrite action = Rewrite::LeaveStanding;
    std::unique_ptr<BaseASTNode> node;
};

// Turn a VM result into ordinary AST, enforcing the operator's declared result
// contract on the way. Both failures here are internal defects: the table and
// its evaluator are written together in this component.
// Every listing at a given level has the same length. Ragged listings are legal
// and useful — they are exactly why nested `list` is the default target — but an
// `array`/`dynarray` has fixed extents and cannot hold one, so the mismatch has
// to be a positioned error rather than a silent flatten.
bool listingIsRectangular(const TermPtr& t) {
    if (!isListing(t) || t->args.empty()) return true;
    std::size_t len = 0;
    bool first = true;
    for (const auto& a : t->args) {
        if (!isListing(a)) continue;
        if (first) { len = a->args.size(); first = false; }
        else if (a->args.size() != len) return false;
        if (!listingIsRectangular(a)) return false;
    }
    return true;
}

// Prepare `S` to materialise `listing` into `spec`'s shape, or report why it
// cannot (BUCHAR/3-2V(c)). Shared by all three surfaces, so one listing obeys
// one rule and produces one diagnostic wherever it stands. `what` names the
// site so each message still reads as its own.
bool prepareListingSynth(const TermPtr& listing, const ListingTargetSpec& spec,
                         const BaseASTNode& at, VM& C, const std::string& what,
                         Synth& S) {
    bool allIntegral = true;
    if (listingDepth(listing, allIntegral) < 0) {
        C.error(at, "B0108", what + " '" + renderText(listing) + "' has elements nested to "
                    "different depths; a collection's element type is the same at "
                    "every position, so this listing has no runtime type");
        return false;
    }
    if (spec.kind == ListingTarget::Aggregate && !listingIsRectangular(listing)) {
        C.error(at, "B0108", what + " '" + renderText(listing) + "' has rows of different "
                    "lengths; an 'array' or 'dynarray' is rectangular, so declare "
                    "a 'list' type here (and convert afterwards with "
                    "'array[T, n, ...](...)' if a fixed shape is wanted)");
        return false;
    }
    // The leaf scalar. A DECLARED type wins outright; only the inferred form
    // falls back to what the terms look like.
    //
    // `realLiterals` is the 3-2T mechanism reused for a new reason: the term
    // algebra is doubles, but an integral value renders as `1` with no '.', and
    // the int-versus-real rule downstream then types it as an INTEGER — so
    // `array[float, 3] = @table[i = 0..2](i)` rejected its own contents.
    S.listing = spec.kind;
    S.listingType = spec.typeNode;
    S.listingLeafIsInt =
        spec.leafTypeName.empty() ? allIntegral : (spec.leafTypeName != "float");
    S.realLiterals = !S.listingLeafIsInt;
    return true;
}

// The first compile-time string ANYWHERE in a term, or null. The companion to
// nonFiniteIn above, and needed for the same reason: the diagnostic has to name
// the offending value, and by materialisation time the only thing left to name
// it from is the term.
TermPtr strIn(const TermPtr& t) {
    if (!t) return nullptr;
    if (isStr(t)) return t;
    for (const auto& a : t->args)
        if (const TermPtr found = strIn(a)) return found;
    return nullptr;
}

RewriteOutcome materialize(const VMResult& r, const OperatorSig& sig,
                           const BaseASTNode& at, VM& C,
                           bool insideSymbolicOperand, bool inTemplateBody,
                           const ListingTargetSpec& target) {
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

    // A number that is not a number may not become ordinary AST (DG-3-N).
    // Reported as a program error rather than an internal one: the arithmetic
    // that overflowed is the author's, even though the value is ours.
    const TermPtr* produced = nullptr;
    if (const auto* alg = std::get_if<AlgebraicResult>(&r))      produced = &alg->term;
    if (produced) {
        if (containsUndefined(*produced)) {
            if (insideSymbolicOperand)
                return { Rewrite::LeaveStanding, nullptr };
            C.error(at, "B0107", "'@" + sig.name + "' evaluates to 'undefined', a "
                        "proved non-finite symbolic result that cannot be compiled; "
                        "inspect it with '@text(...)' or change the expression");
            return {};
        }
        if (const TermPtr bad = nonFiniteIn(*produced)) {
            C.error(at, "'@" + sig.name + "' evaluates to '" + renderText(*produced) +
                        "', which contains the value '" + numText(bad->number) +
                        "'; that is not a number and cannot be compiled");
            return {};
        }
    }

    // A listing cannot become ordinary AST (DG-3-I stage (i)) — but WHERE that
    // is reported decides whether listings are usable at all.
    //
    // The rewrite walk evaluates children before their parents, so in
    // `@length(@table[i = 0..2](i))` the inner operator is reached first, while
    // the only consumer that could have accepted its listing has not run yet.
    // Refusing unconditionally here would therefore reject every composition and
    // leave `@table` able to produce a value nothing is allowed to read.
    //
    // `insideSymbolicOperand` is exactly the missing fact, and the walk has it
    // for free: a listing standing in another operator's operand is not
    // escaping, it is being passed. Such a node is LEFT STANDING and the parent
    // picks it up through termFromAst → evaluateToTerm — the same path a nested
    // `@` reached by inlining already takes — after which the parent's own
    // materialisation replaces the whole subtree and the standing node goes away
    // with it.
    //
    // Anywhere else, the listing either takes a declared shape (stage (ii)) or
    // genuinely has nowhere to go, which is a program error reported here and
    // now: one diagnostic, at the operator that produced the value.
    Synth S{ nodeTypePrefix(at), at.getToken() };
    // A ROOT string is exempt from everything below (BUCHAR/3-5). It is not an
    // algebraic operand, so `containsNonAlgebraic` answers true for it -- but
    // unlike a listing it has exactly one ordinary AST form and needs nothing to
    // say what shape it takes. `Sort` answers admissibility, not compilability,
    // and this is the site where the difference is load-bearing.
    //
    // It is not left standing inside another operator's operand either: a listing
    // is left standing because materialising it would destroy it, while a string
    // materialises into a StringLiteralASTNode that the enclosing operator's own
    // `termFromAst` reads straight back as a Str. Round-tripping is cheaper than
    // a second mechanism, and it is why `@slice[at = 0..1](@slice[at = 0..2](s))`
    // composes with no work here.
    if (produced && containsNonAlgebraic(*produced) && !isStr(*produced)) {
        if (insideSymbolicOperand) return { Rewrite::LeaveStanding, nullptr };

        // Stage (ii): a declared collection type at the site says what shape the
        // listing takes, and the walk read that from the declaration's TYPE
        // syntax before descending. Restricted to a listing at the ROOT — a
        // listing buried inside an `Add` is nonsense that must keep failing.
        if (target.kind != ListingTarget::None && isListing(*produced)) {
            if (!prepareListingSynth(*produced, target, at, C,
                                     "'@" + sig.name + "' evaluates to the listing",
                                     S))
                return {};
        }
        // ... and an `expr` body is the other place a listing is at home. Such a
        // body is never lowered — it is instantiated at each reference — so the
        // listing is not escaping into the program, it is the declaration's
        // VALUE. Here it does materialise, into the `{...}` surface, because the
        // body has to persist as AST for later instantiation; in an operand it
        // does not, because the parent consumes the term directly. Two contexts,
        // two mechanisms, one rule about where a listing may be.
        //
        // Without this, `expr g(x) = @table[i = 0..2](i * x);` was rejected while
        // the identical `{0, x, 2 * x}` literal was accepted — an inconsistency
        // rather than a rule, and it blocked every listing-valued declaration.
        // A string standing INSIDE an ARITHMETIC term is its own mistake with
        // its own repair, and it reaches here only by substitution -- the `+`
        // arm of termFromAst refuses the written forms where the operator is
        // still visible. Reporting it as a listing with nowhere to go would send
        // the reader looking for a listing they never wrote.
        //
        // A LISTING is excluded rather than searched: `{"row_0", "row_1"}` has
        // strings in it and is not one of them in an arithmetic position -- it
        // is a listing, and it takes the listing path below or materialises into
        // its own surface. Searching the whole tree here would have rejected
        // every listing of strings, which is one of the shapes this phase exists
        // to make work.
        else if (const TermPtr text =
                     isListing(*produced) ? nullptr : strIn(*produced)) {
            C.error(at, "'@" + sig.name + "' evaluates to '" +
                        renderText(*produced) + "', in which the compile-time "
                        "string " + toText(text) + " stands in an arithmetic "
                        "position; '+' joins strings and '@length', '@part' and "
                        "'@slice' read them, but a string is not a number");
            return {};
        }
        else if (!inTemplateBody) {
            C.error(at, "B0108", "'@" + sig.name + "' evaluates to the listing '" +
                        renderText(*produced) + "', and a listing is a "
                        "compile-time value that cannot become part of the "
                        "compiled program unless something says what shape it "
                        "takes; declare the target with a 'list', 'array', "
                        "'dynarray' or 'tuple' type, or select an element with "
                        "'@part' or its size with '@length'");
            return {};
        }
    }

    std::unique_ptr<BaseASTNode> root;
    if (const auto* alg = std::get_if<AlgebraicResult>(&r))      root = astFromTerm(alg->term, S);
    else if (const auto* tx = std::get_if<TextResult>(&r))       root = makeStringNode(tx->text, S);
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
RewriteOutcome evaluate(const BaseASTNode& symNode, VM& C, const WalkContext& W) {
    const bool inTemplateBody = (W.enclosingDecl != nullptr);
    Env env;
    env.scope = W.scope;
    env.enclosingDecl = W.enclosingDecl;
    VMResult result;
    // Evaluation first: its shape validation is what reports an unknown operator
    // name, so looking the signature up before it would swallow that diagnostic.
    const Eval status = evaluateResult(symNode, C, env, result);
    // Postponed to instantiation rather than failed. Only meaningful inside a
    // template — everywhere else there is no later binding to wait for, and the
    // evaluator does not ask for it.
    if (status == Eval::Deferred && inTemplateBody)
        return { Rewrite::Defer, nullptr };
    if (status != Eval::Ok) return {};

    const OperatorSig* sig = findOperator(scalarOf(symNode, "operation_name"));
    if (!sig) return {};   // unreachable: shape validation rejects unknown names
    return materialize(result, *sig, symNode, C, W.insideSymbolicOperand,
                       inTemplateBody, W.listingTarget);
}

// BUCHAR/3-2O: run the `Effect` operators standing as ITEMS of a `derive` body.
//
// The walk cannot simply descend into the body — `bindsFormals` skips it, and for
// a reason that has not weakened: an operator inside a BINDING's value must wait
// for the formals a call site supplies, and evaluating `@d[wrt = x](U)` here
// would fold it to 0 and overwrite the recipe permanently.
//
// This is narrower than descending, and the narrowness is the whole design. It
// looks at the body's top-level ITEMS only, never inside a binding's value, and
// it evaluates one only when the signature table says the operator produces no
// value and belongs in statement position. `@dimcheck` is consumed here;
// `@log` (BUCHAR/3-8) is retained when its timing includes replay, so runDerive
// can evaluate it with the formals and preceding intermediates bound.
//
// Erasure is clearing the link's ITEM, exactly as `Rewrite::Erase` does in
// statement position. A log whose timing includes replay stays in the retained
// recipe body and disappears with the derive declaration after the VM stage.
void runDeriveBodyEffects(BaseASTNode& deriveNode, VM& C, const WalkContext& W) {
    BaseASTNode* body = nullptr;
    if (!deriveNode.getField("BODY", body) || !body) return;

    for (BaseASTNode* link = body; link; ) {
        BaseASTNode* item = nullptr;
        link->getField("ITEM", item);

        BaseASTNode* next = nullptr;
        link->getField("NEXT", next);

        if (item && isNodeType(*item, "SymbolicASTNode")) {
            const OperatorSig* sig =
                findOperator(scalarOf(*item, "operation_name"));
            // An unknown name, or one with a value, is left for the ordinary
            // diagnostic path rather than half-run here.
            if (sig && sig->result.domain == ResultDomain::Effect &&
                sig->placement == Placement::StatementOnly) {
                Env env;
                env.scope = W.scope;
                env.insideDerive = true;
                env.logMoment = LogMoment::Declaration;
                VMResult result;
                if (evaluateResult(*item, C, env, result) == Eval::Ok) {
                    const bool retainedLog =
                        scalarOf(*item, "operation_name") == "log" &&
                        logReplays(readLogWhen(*item));
                    if (!retainedLog) {
                        std::unique_ptr<BaseASTNode> nothing;
                        link->setField("ITEM", nothing);
                    }
                }
            }
        }
        link = next;
    }
}

// BUCHAR/3-3: is this call node a `derive` invocation?
const DeriveDecl* calleeIsDerive(const BaseASTNode& node, const DeclScope* scope) {
    SymbolicCallSite call;
    if (!readSymbolicCallSite(node, scope, call)) return nullptr;
    return lookupDerive(call.lookupScope, call.name);
}

// A bare reference to a symbolic `expr` standing in ORDINARY value position —
// `let a := k;`, `print(k)`, `k + 1.` (BUCHAR/3-4, SG1).
//
// This position was unhandled, and the three ways it failed were all silent.
// `print(k)` emitted nothing and exited 0; `let a := k + 1.;` printed a garbage
// pointer value; and `let a := k; print("x" + a);` produced
// `call ptr @buchar_string_concat(ptr %2, i64 undef)` and `IR verification
// failed`. Nothing typed the reference, so what reached lowering depended on
// which consumer happened to read it. Under SG1 a semantic mismatch is a
// source-located diagnostic before LLVM emission, and raw IR in the output is by
// definition a defect in this pass rather than in the backend.
//
// The two answers, split by arity, and both already established elsewhere:
//
//   - ZERO formals is the applied form with nothing to apply. `k` and `k()` name
//     the same value, and `k()` already works end to end, so the reference is
//     rewritten INTO the call rather than given a second expansion path. SEX-4's
//     arity check, `buchar_infer_symbolic_call_type`, and the lowering
//     substitution then serve one shape, which is what keeps the two spellings
//     from ever disagreeing.
//   - ONE OR MORE formals cannot stand bare, which is DG-3-W(A): a reference
//     leaves the formals free under their declared names, so the use site would
//     depend on the callee's formal SPELLING and a mismatch is a silent zero
//     rather than an error. The wording matches the operand-position refusal in
//     `termFromAst` deliberately — one rule, said the same way wherever it is
//     met.
//
// Inside a symbolic operand this does not run: `termFromAst` owns that position
// and `Position::Reference` legalises exactly the unapplied form there, which is
// the one place an operator binds the formals itself.
bool fieldNameIs(const std::string& fieldName, const char* want);

// Does a string literal occur anywhere in this subtree? A cheap syntactic
// pre-test, and deliberately only that: it decides whether evaluating a body is
// WORTH attempting, never what the body means. A false positive costs one
// evaluation that declines; a false negative cannot occur, because a term can
// only become a string by way of a literal that was written or by an operator
// that already materialised into one before this runs.
bool containsStringLiteral(const BaseASTNode& n) {
    if (isNodeType(n, "StringLiteralASTNode")) return true;
    for (const auto& f : n.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;
        const BaseASTNode* child = nullptr;
        if (!n.getField(f.name, child) || !child) continue;
        if (containsStringLiteral(*child)) return true;
    }
    return false;
}

// A reference to a symbolic `expr` whose body is a compile-time string, standing
// in ORDINARY value position: `let b: string = banner;` and `labelled(1)`
// (BUCHAR/3-5).
//
// WHY THIS SITE AND NOT SEX-4. Left to the call path, `expr banner = "model_" +
// 3 + ".buex";` reaches the back end as written and lowers to two
// `bucle_string_view_concat` calls plus an int-to-string conversion, run every
// time the program executes. That produces the right characters, which is why it
// was never noticed -- but a compile-time string computed at run time is the
// feature not existing. Folding here makes it a literal in the compiled program,
// and it is the second half of the round trip `makeStringNode` was already built
// for. It also settles the type: `inferSymbolicBodyType` has no rule for a
// string body, so the applied form did not merely lower badly, it did not
// compile.
//
// BOTH SPELLINGS, deliberately. `banner` and `banner(...)` name the same value,
// and the bare-reference expander below exists precisely to stop the two
// disagreeing; a fold that caught only one would reintroduce the split it was
// written to close. termFromAst already reads both shapes -- its Identifier arm
// inlines a formal-less declaration, its Call arm binds the arguments first --
// so one call covers them.
//
// Guarded on the body actually MENTIONING a string rather than attempted for
// every declaration, because evaluating a body can record diagnostics and a
// numeric `expr` must not acquire an error from a fold nobody asked for. Once a
// string literal is in there the body IS a string expression, and a diagnostic
// from evaluating it is a real one -- `expr s = "a" * 2;` is reported at the
// use, exactly as every other body error is.
std::unique_ptr<BaseASTNode> foldCompileTimeStringReference(
        const BaseASTNode& child, VM& C, const WalkContext& W) {
    if (W.insideSymbolicOperand || W.insideDeriveDecl) return nullptr;

    const SymbolicDecl* decl = nullptr;
    bool ambiguous = false;
    if (isNodeType(child, "IdentifierASTNode")) {
        // A role marks an identifier that is not a value reference at all, and
        // the structural fields are excluded by the caller below.
        if (!scalarOf(child, "role").empty()) return nullptr;
        decl = lookupSymbolic(W.scope, scalarOf(child, "name"), ambiguous);
    } else if (isNodeType(child, "CallASTNode")) {
        SymbolicCallSite call;
        if (!readSymbolicCallSite(child, W.scope, call)) return nullptr;
        decl = lookupSymbolic(call.lookupScope, call.name, ambiguous);
    }
    // An ambiguous name is reported where it is used symbolically; an unresolved
    // one is an ordinary identifier and none of this pass's business.
    if (ambiguous || !decl) return nullptr;

    const BaseASTNode* body = decl->body();
    if (!body || !containsStringLiteral(*body)) return nullptr;

    Env env;
    env.scope = W.scope;
    env.enclosingDecl = W.enclosingDecl;
    const TermPtr t = termFromAst(child, C, env, Position::Value);
    if (!t || !isStr(t)) return nullptr;

    Synth S{ nodeTypePrefix(child), child.getToken() };
    return makeStringNode(t->name, S);
}

std::unique_ptr<BaseASTNode> expandBareSymbolicReference(
        const std::string& field, const BaseASTNode& child, VM& C,
        const WalkContext& W) {
    if (W.insideSymbolicOperand || W.insideDeriveDecl) return nullptr;
    if (!isNodeType(child, "IdentifierASTNode")) return nullptr;

    // A role marks an identifier that is not a value reference at all: a callee,
    // a field name, a named argument's label, a `for` binding, an enum member.
    // An ordinary reference carries none, so this one test covers every
    // structural position the grammar assigns.
    if (!scalarOf(child, "role").empty()) return nullptr;
    // ... and these are the structural slots that hold a bare, role-less name:
    // the name being declared, a formal list, a group's target list.
    if (fieldNameIs(field, "name") || fieldNameIs(field, "formals")
        || fieldNameIs(field, "targets") || fieldNameIs(field, "outputs"))
        return nullptr;

    const std::string name = scalarOf(child, "name");
    if (name.empty()) return nullptr;

    bool ambiguous = false;
    const SymbolicDecl* decl = lookupSymbolic(W.scope, name, ambiguous);
    // An ambiguous name is already reported where it is used symbolically; an
    // unresolved one is an ordinary identifier and none of this pass's business.
    if (ambiguous || !decl) return nullptr;

    if (!decl->formals.empty()) {
        const std::string arity = std::to_string(decl->formals.size());
        C.error(child, "B0093", "'" + name + "' is a symbolic expression declared with " +
                       arity + " formal(s), so it cannot stand here as a plain "
                       "symbol: write '" + name + "(...)' with " + arity +
                       " argument(s)");
        return nullptr;
    }

    Synth S{ nodeTypePrefix(child), child.getToken() };
    auto call = makeNode("CallASTNode", S);
    call->setField("CALLEE", makeIdentifierNode(name, "func_callee", S));
    return call;
}

// Replay a `derive` where its call stands, and hand back the ordinary AST its
// single output materialises to (BUCHAR/3-3, Layer 4).
//
// WHY THE WALK MUST DO THIS, rather than leaving it to a reference. A derive call
// sits in the BODY of an `expr` declaration, and the walk deliberately does not
// evaluate `expr` bodies — they are left standing for a reference to inline. But
// nothing ever inlines this one: an ordinary `expr` call in value position is
// expanded at LOWERING by SEX-4, which knows nothing about `derive`, so the call
// would reach ordinary semantics as `'Grad' is not callable` (measured).
//
// Expanding here also runs the recipe ONCE per `expr` declaration rather than once
// per reference, and it works because a formal of the enclosing `expr` is a free
// symbol: `Grad(0.5*m*v^2., v)` binds `U` to that term and `x` to `Sym(v)`, so
// differentiating by `v` yields `m*v` and `expr dEdv(m, v) = m * v;` is what the
// rest of the pipeline sees — a declaration indistinguishable from a hand-written
// one, which is this stage's whole contract.
// Run the recipe at this call site and return its outputs, one entry per name in
// the `derive`'s `->` list. Empty means a diagnostic was recorded.
//
// Memoised on the call node, so however many names read the result — one, or N via
// a group — the recipe runs once. That is also what makes a forward reference safe:
// a target read before its group is expanded gets the very answer the expansion
// will use, rather than a second independent run.
std::vector<TermPtr> expandDeriveCallToTerms(const BaseASTNode& call,
                                            const DeriveDecl& decl, VM& C,
                                            const DeclScope* scope,
                                            const BaseASTNode* enclosingDecl) {
    const auto memo = C.groupMemo.find(&call);
    if (memo != C.groupMemo.end()) return memo->second;

    SymbolicCallSite callSite;
    if (!readSymbolicCallSite(call, scope, callSite)) return {};
    const std::string& name = callSite.name;

    Env env;
    env.scope = scope;
    env.enclosingDecl = enclosingDecl;

    std::vector<TermPtr> args;
    for (const BaseASTNode* a = callSite.arguments; a; a = childOf(*a, "NEXT")) {
        const BaseASTNode* value = childOf(*a, "VALUE");
        if (!value) continue;
        if (childOf(*a, "NAME")) {
            C.error(call, "'" + name + "' takes positional arguments; a 'derive' "
                          "binds its formals by position, not by name");
            return {};
        }
        const TermPtr t = termFromAst(*value, C, env, Position::Value);
        if (!t) return {};
        args.push_back(t);
    }

    // One entry per output, never split back out of a Listing: an `Undefined`
    // output absorbs the listing it stands in (BUCHAR/3-21), so the count is the
    // header's only when the outputs are kept apart from the start.
    std::vector<TermPtr> outs = runDeriveOutputs(call, name, decl, args, C, env);
    if (outs.empty()) return {};

    C.groupMemo.emplace(&call, outs);
    return outs;
}

std::unique_ptr<BaseASTNode> expandDeriveCall(const BaseASTNode& call,
                                             const DeriveDecl& decl,
                                             VM& C, const WalkContext& W) {
    SymbolicCallSite callSite;
    if (!readSymbolicCallSite(call, W.scope, callSite)) return nullptr;
    const std::string& name = callSite.name;

    const std::vector<TermPtr> outs =
        expandDeriveCallToTerms(call, decl, C, W.scope, W.enclosingDecl);
    if (outs.empty()) return nullptr;

    if (outs.size() > 1) {
        C.error(call, "'" + name + "' produces " + std::to_string(outs.size()) +
                      " expressions, so it needs a group binding: write 'expr {" +
                      decl.outputs.front() + "(...), ...} = " + name + "(...);'");
        return nullptr;
    }
    // Inside another operator's operand the result is being passed, not compiled:
    // left standing, `@text` reads it and any other operator reports it itself,
    // exactly as an operator's own `undefined` result is treated.
    if (containsUndefined(outs.front())) {
        if (W.insideSymbolicOperand) return nullptr;
        C.error(call, "B0107", "'" + name + "' derives 'undefined' for its output '" +
                      decl.outputs.front() + "', a proved non-finite symbolic result "
                      "that cannot be compiled; inspect it with '@text(...)' or "
                      "change the arguments");
        return nullptr;
    }
    if (const TermPtr bad = nonFiniteIn(outs.front())) {
        C.error(call, "'" + name + "' produced a non-finite value (" +
                      numText(bad->number) + ")");
        return nullptr;
    }
    const Synth S{ nodeTypePrefix(call), call.getToken() };
    return astFromTerm(outs.front(), S);
}

// BUCHAR/3-7 (DG-3-AA revisited, 2026-08-10): `checkTargetFormals` stood here and
// required a target's formals and its derived term to agree in both directions.
// The rule is WITHDRAWN, in both directions and for every binding form.
//
// It could not distinguish a modelling mistake from ordinary physics. Applying a
// general recipe to a special case legitimately produces a result that does not
// mention a formal — `@d[wrt = q](0.5*m*v^2.)` is 0 because that IS the
// derivative, and a constant model is a constant. Both were reported as errors,
// which made a large class of correct numerical modelling uncompilable.
//
// The two shapes are structurally identical, so no predicate separates them: the
// placeholder mistake (a bare symbol passed where the model expression belonged)
// and the legitimate special case both yield a constant term with dead formals.
// A language that cannot tell them apart must not reject either.
//
// The behaviour is now locked as accepted, with the reasoning, by t590, t591 and
// t598-t600. Restoring it as a WARNING remains open and is the honest home for
// it, but BUCLE has no warning channel: `SemDiagnostic` carries no severity and
// every entry in `sem.errors` is fatal at four sites. That is core work, tracked
// separately.

// Expand `expr {t1(..), t2(..), ...} = <derive call>;` into N ordinary `expr`
// declarations (BUCHAR/3-3, Layer 4).
//
// Returns false having recorded a diagnostic, or true having replaced `field` on
// `parent` with the LAST target and queued the earlier ones in `site.pending`.
// That split is exactly what `splicePending` (3-2R) was built for: it inserts the
// pending items ahead of the current statement and keeps the current one last, so
// queueing 1..N-1 and replacing the group with N yields declaration order 1..N.
bool expandExpressionGroup(BaseASTNode& parent, const std::string& field,
                           BaseASTNode& group, StatementSite& site,
                           VM& C, const WalkContext& W) {
    const BaseASTNode* callNode = childOf(group, "BODY");
    if (!callNode) return false;
    const DeriveDecl* decl = calleeIsDerive(*callNode, W.scope);
    if (!decl) {
        C.error(*callNode, "a group binding 'expr {...} = ...' takes a 'derive' "
                           "call on the right: only a derive produces several "
                           "expressions at once");
        return false;
    }

    // Targets, in declaration order.
    std::vector<const BaseASTNode*> targets;
    for (const BaseASTNode* link = childOf(group, "TARGETS"); link;
         link = childOf(*link, "NEXT"))
        if (const BaseASTNode* t = childOf(*link, "ITEM")) targets.push_back(t);
    if (targets.empty()) return false;

    auto expanded =
        expandDeriveCallToTerms(*callNode, *decl, C, W.scope, W.enclosingDecl);
    if (expanded.empty()) return false;

    if (expanded.size() != targets.size()) {
        C.error(group, "B0078", "this binding names " + std::to_string(targets.size()) +
                       " target(s) but the 'derive' produces " +
                       std::to_string(expanded.size()) +
                       "; the two must match one for one, in order");
        return false;
    }

    // Build each replacement declaration, checking it before anything is spliced:
    // a diagnostic must leave the tree untouched.
    const Synth S{ nodeTypePrefix(group), group.getToken() };
    std::vector<std::unique_ptr<BaseASTNode>> built;
    std::vector<const BaseASTNode*> originals;
    std::vector<std::string> names;
    for (std::size_t i = 0; i < targets.size(); ++i) {
        const std::string name = declaredName(*targets[i]);

        if (containsUndefined(expanded[i])) {
            SymbolicCallSite callSite;
            readSymbolicCallSite(*callNode, W.scope, callSite);
            C.error(*targets[i], "B0107", "'" + name + "' is bound to output '" +
                                 decl->outputs[i] + "' of '" + callSite.name +
                                 "', which derives 'undefined', a proved non-finite "
                                 "symbolic result that cannot be compiled; inspect "
                                 "it with '@text(...)' or change the arguments");
            return false;
        }
        if (const TermPtr bad = nonFiniteIn(expanded[i])) {
            C.error(*targets[i], "'" + name + "' derived a non-finite value (" +
                                 numText(bad->number) + ")");
            return false;
        }
        auto body = astFromTerm(expanded[i], S);
        if (!body) {
            C.error(*targets[i], "the expression derived for '" + name +
                                 "' cannot be written as ordinary BUCHAR");
            return false;
        }
        auto fresh = cloneSubtree(*targets[i]);
        fresh->setField("BODY", body);
        built.push_back(std::move(fresh));
        originals.push_back(targets[i]);
        names.push_back(name);
    }

    // Repoint the scope entries at the copies BEFORE the group is freed.
    //
    // THE HAZARD OF THIS LAYER. buildScopeTree registered each target's
    // SymbolicDecl::declNode as the node INSIDE the group, because that is the only
    // node that existed then. `SymbolicDecl::body()` reads BODY lazily through it,
    // deliberately (a cached body pointer dangles when the walk replaces a
    // subtree). The AST kernel has no takeField, so a target can only be COPIED
    // out — and the moment the group's field is overwritten the originals are
    // freed. A later reference to one of these names would then read freed memory,
    // which is a use-after-free rather than a diagnostic.
    if (DeclScope* scope = C.mutableScope(W.scope)) {
        for (std::size_t i = 0; i < built.size(); ++i) {
            const auto it = scope->symbolic.find(names[i]);
            if (it != scope->symbolic.end() && it->second.declNode == originals[i])
                it->second.declNode = built[i].get();
        }
    }
    // Whatever the walk memoised for this group is now spent.
    C.groupMemo.erase(&group);

    // Last target replaces the group; the earlier ones queue ahead of it.
    for (std::size_t i = 0; i + 1 < built.size(); ++i)
        site.pending.push_back(std::move(built[i]));
    parent.setField(field, built.back());
    return true;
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
    sem.taggedUnionAlternative.erase(&node);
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

// Where an operator may stand.
//
// Two rules, both driven by `OperatorSig::placement` rather than by the operator
// name, so a future row gets them for free.
//
// `StatementOnly` — `@log` and `@save` produce no value, so unlike every other
// operator they have nowhere to leave a result: the only position that makes
// sense is a statement of its own, where erasing them leaves a well-formed
// program behind. Anywhere else — a declaration's initialiser, a call argument,
// one side of an operator — the surrounding construct needs a value that will
// never exist.
//
// `ValueOnly` — `@snapshot` is the mirror image: it does produce a value, and a
// statement slot would silently discard it. For an operator whose whole point is
// that it *keeps* what it saves, that discard is a mistake worth naming rather
// than a harmless no-op.
//
// Either way the repair is the sibling operator, which is what makes the split
// discoverable instead of a second spelling to memorise.
//
// `statementSlot` is computed by the walk rather than read off the parent,
// because the parent alone cannot answer it. A statement inside any body is a
// `StmtItemASTNode.STMT`, but a *top-level* one is a `SequenceItemASTNode.ITEM`
// — and that same node type also carries a symbolic operator's operands, so
// `@d[x](@log("m"))` would look identical to a top-level statement from here.
// Only the chain the item hangs from tells them apart.
bool placementOk(bool statementSlot, const BaseASTNode& symNode, VM& C) {
    const OperatorSig* sig = findOperator(scalarOf(symNode, "operation_name"));
    if (!sig) return true;   // unknown name; shape validation reports it

    // The repair clause, present only for an operator that has a sibling. An
    // operator without one — `@log` — keeps the message it already had, to the
    // byte: a position rule gaining a second case is no reason for an unrelated
    // diagnostic to move.
    const auto repair = [&sig](const std::string& what) {
        return sig->placementSibling.empty()
             ? std::string()
             : ("; or write '@" + sig->placementSibling + "' here, which " + what);
    };

    if (sig->placement == Placement::StatementOnly && !statementSlot) {
        C.error(symNode, "B0097", "'@" + sig->name + "' produces no value, so it cannot "
                         "stand here: write it as a statement of its own, '@" +
                         sig->name + "(...);', on its own line" +
                         repair("saves the expression and keeps it"));
        return false;
    }

    if (sig->placement == Placement::ValueOnly && statementSlot) {
        C.error(symNode, "B0097", "'@" + sig->name + "' keeps the expression it saves, so "
                         "as a statement of its own its result would be "
                         "discarded" + repair("saves without keeping"));
        return false;
    }

    return true;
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
// Does duplicating this argument duplicate its evaluation?
//
// A bare identifier is a variable read and a numeric literal is a constant, so
// repeating either is free. Anything else may compute something, and computing
// it twice is observable.
bool argumentIsRepeatable(const BaseASTNode& value) {
    return isNodeType(value, "IdentifierASTNode")
        || isNodeType(value, "NumberLiteralASTNode");
}

// The ARG links whose value would cost something to repeat, in written order.
// Returned as the links rather than the values because hoisting replaces the
// value in its link.
std::vector<BaseASTNode*> computedArguments(BaseASTNode& call) {
    std::vector<BaseASTNode*> out;
    BaseASTNode* arg = nullptr;
    call.getField("ARGS", arg);
    while (arg) {
        BaseASTNode* value = nullptr;
        arg->getField("VALUE", value);
        if (value && !argumentIsRepeatable(*value)) out.push_back(arg);
        BaseASTNode* next = nullptr;
        arg->getField("NEXT", next);
        arg = next;
    }
    return out;
}

// BUCHAR/3-2R: bind this call's non-repeatable arguments to temporaries.
//
// `inlineDeclaration` substitutes TERMS, so a formal occurring n times
// reproduces its argument n times, while `lower_symbolic_call` substitutes a
// value lowered exactly ONCE — `expr G(x) = x*x + x;` with `G(bump())` calls
// `bump()` a single time even though `x` occurs three times. Materialising a
// listing must not quietly weaken that, which is why an argument that could
// compute something was refused outright until this phase.
//
// Hoisting keeps the guarantee rather than trading it away: after
// `let _t1 := bump();` what the elements repeat is a READ of `_t1`, and the call
// happens once, at the spliced declaration. Same guarantee, wider surface.
//
// Returns false when it declines, having reported why; true when the call is
// ready to be read as a term, whether or not anything was hoisted.
bool hoistCallArguments(BaseASTNode& call, VM& C, const WalkContext& W) {
    const std::vector<BaseASTNode*> needHoist = computedArguments(call);
    if (needHoist.empty()) return true;

    // Splicing a declaration means having somewhere to splice it. A statement
    // list is that place, and at module level inside an initialiser there is
    // none — which is a program error naming the repair, not a silent decline.
    if (!W.site || C.stage != Stage::Untyped) {
        C.error(call, "a symbolic expression that yields a listing needs each "
                      "argument that computes something to be bound to a "
                      "variable first, and there is no statement here to bind it "
                      "in; declare the argument as a separate 'let' above this "
                      "one");
        return false;
    }

    for (BaseASTNode* target : needHoist) {
        const BaseASTNode* value = childOf(*target, "VALUE");
        if (!value) continue;

        // A deterministic serial, and a collision with a user name is reported
        // rather than silently stepped around: a generated declaration the
        // programmer can read is worth more than one that always succeeds.
        const std::string name = "_t" + std::to_string(++C.tempSerial);
        if (bindingExists(W.scope, name)) {
            C.error(*value, "hoisting this argument needs the name '" + name +
                            "', which is already declared here; rename that "
                            "declaration");
            return false;
        }

        Synth S{ nodeTypePrefix(*value), value->getToken() };
        auto decl = makeNode("LetValueDeclASTNode", S);
        decl->setField("NAME", makeIdentifierNode(name, "", S));
        // TYPE stays null: that is the inferred `let x := e;` form, so ordinary
        // semantics computes the temporary's type. It matters more than it looks
        // — for a physical-quantity argument that type is a DIMENSION the VM
        // would otherwise have to derive and carry.
        decl->setField("VALUE", cloneSubtree(*value));
        W.site->pending.push_back(std::move(decl));

        target->setField("VALUE", makeIdentifierNode(name, "", S));
    }
    return true;
}

// Put `site`'s pending declarations in front of the statement it was opened for.
//
// `L = { F: cur, NEXT: rest }` becomes
// `L = { F: d1, NEXT: { F: d2, NEXT: { F: cur, NEXT: rest } } }`, so the
// statement keeps its place in the list and `L`'s parent is never touched — which
// is what makes this work with no parent pointer in the AST.
//
// `cur` and `rest` are COPIED into the new tail link for the reason `cloneSubtree`
// records: a child cannot be detached from its parent, only overwritten. Copying
// `rest` costs one pass over the remainder of this statement list, which is why
// the drain runs ONCE, at the end of the link's own `rewrite` — by then both have
// already been walked, so the copy carries their rewritten form, and no pointer
// the walk still holds refers into what is replaced.
void splicePending(StatementSite& site) {
    if (site.pending.empty() || !site.link || !site.itemField) return;

    BaseASTNode* link = site.link;
    const Synth S{ nodeTypePrefix(*link), link->getToken() };
    const std::string itemField = site.itemField;
    const std::string linkType = nodeTypeName(*link);

    auto tail = makeNode(linkType.c_str(), S);
    if (const BaseASTNode* current = childOf(*link, itemField.c_str()))
        tail->setField(itemField, cloneSubtree(*current));
    if (const BaseASTNode* rest = childOf(*link, "NEXT"))
        tail->setField("NEXT", cloneSubtree(*rest));

    for (std::size_t i = site.pending.size(); i-- > 1; ) {
        auto next = makeNode(linkType.c_str(), S);
        next->setField(itemField, site.pending[i]);
        next->setField("NEXT", tail);
        tail = std::move(next);
    }

    link->setField(itemField, site.pending.front());
    link->setField("NEXT", tail);
    site.pending.clear();
}

// Is this symbolic declaration's body a listing? Cheap and syntactic: 3-2P
// materialises a listing-valued `expr` body back into its `{...}` surface, so
// the body node itself answers without evaluating anything — which matters,
// because the caller asks precisely when it must NOT evaluate.
bool declBodyIsListing(const SymbolicDecl& decl) {
    const BaseASTNode* body = decl.body();
    return body && isNodeType(*body, "ListingLiteralASTNode");
}

// Surfaces 2 and 3 of BUCHAR/3-2V(c): a listing reaching a declared collection
// slot as something other than an `@` operator's result — a written `{...}`
// literal, or a call to a listing-valued `expr`. Returns the replacement node,
// or null when this child is neither (or cannot be materialised).
//
// Routing the `expr` call through the VM here, rather than teaching
// `lower_symbolic_call` to build an aggregate, is what keeps this phase
// sem-only: the call node is gone before the dimension-inference hook in
// `json_hooks.cpp` or anything in lowering ever sees it.
std::unique_ptr<BaseASTNode> materialiseListingValue(BaseASTNode& child, VM& C,
                                                     const WalkContext& W) {
    const bool isLiteral = isNodeType(child, "ListingLiteralASTNode");
    SymbolicCallSite call;
    const bool isCall = readSymbolicCallSite(child, W.scope, call);
    if (!isLiteral && !isCall) return nullptr;

    Env env;
    env.scope = W.scope;
    env.enclosingDecl = W.enclosingDecl;

    if (isCall) {
        // Only a call to a symbolic `expr` can yield a listing; an ordinary
        // function or record constructor must be left completely alone.
        const SymbolicDecl* decl = nullptr;
        Env lookupEnv = env;
        lookupEnv.scope = call.lookupScope;
        if (!resolveDeclaration(child, call.name, C, lookupEnv, decl)
            || !decl)
            return nullptr;
        // Screened BEFORE evaluating, not after: `termFromAst` would report an
        // argument it cannot read as a term, and a diagnostic about the inside
        // of an argument would be the wrong story entirely.
        //
        // A body that is not a listing still declines here without a word, as it
        // always has. Only a listing-valued one is materialised at this site, so
        // only that one is worth rewriting — and hoisting for a call about to be
        // handed back untouched would leave a temporary initialising nothing.
        if (!computedArguments(child).empty()) {
            if (!declBodyIsListing(*decl)) return nullptr;
            if (!hoistCallArguments(child, C, W)) return nullptr;
        }
    }

    const TermPtr term = termFromAst(child, C, env, Position::Value);
    if (!term || !isListing(term)) return nullptr;

    Synth S{ nodeTypePrefix(child), child.getToken() };
    if (!prepareListingSynth(term, W.listingTarget, child, C, "the listing", S))
        return nullptr;
    return astFromTerm(term, S);
}

void rewrite(BaseASTNode& node, VM& C, WalkContext W);

// One node of the rewrite walk, with its `NEXT` link handed back in `chainNext`
// and `chainW` rather than walked here (BUCHAR/3-18). `site` is this node's own
// statement site, drained by the caller once the rest of the chain is walked.
void rewriteLink(BaseASTNode& node, VM& C, WalkContext W, StatementSite& site,
                 BaseASTNode*& chainNext, WalkContext& chainW) {
    const auto sit = C.scopeOf.find(&node);
    if (sit != C.scopeOf.end()) W.scope = sit->second;

    // Descending into a symbolic declaration makes it the enclosing one for
    // everything below, which is how `@snapshot` inside a body learns whose
    // formals it is saving.
    if (isNodeType(node, "ExpressionDeclASTNode")) W.enclosingDecl = &node;

    const bool isProgram  = isNodeType(node, "ProgramASTNode");
    const bool isSeqItem  = isNodeType(node, "SequenceItemASTNode");
    const bool isStmtItem = isNodeType(node, "StmtItemASTNode");

    // Everything below a symbolic operator is inside its operand list, and stays
    // so through the SequenceItem/ArgItem chain that carries it. Threaded rather
    // than tested at the point of use because the immediate parent of a nested
    // `@` node is a SequenceItemASTNode, not the operator — so "is my parent
    // symbolic" cannot be asked locally and has to be carried down, exactly as
    // `enclosingDecl` already is.
    if (isNodeType(node, "SymbolicASTNode")) {
        W.insideSymbolicOperand = true;
        // A listing standing in an operand is being PASSED, not escaping, so it
        // must be left standing for the parent to consume as a term. Any target
        // inherited from an enclosing declaration would materialise it too soon.
        W.listingTarget = {};
    }

    // A `{a, b, c}` written where nothing will ever read it (BUCHAR/3-2P).
    // Checked HERE rather than by a semantic hook for a structural reason: the
    // rule is "is this inside something that consumes listings", and AST nodes
    // carry no parent pointer, so it is only answerable where the enclosing
    // facts are already threaded — which is this walk.
    //
    // The legal homes are an operator's operand, an `expr` declaration body, and
    // (3-2V(c)) a declaration whose TYPE says what shape the listing takes. The
    // second is legal because such a body is never lowered: it is inlined at
    // each reference, and the reference is what has to be legal. The third is
    // handled in the field loop below, where the literal can be REPLACED in its
    // parent; a node cannot replace itself.
    //
    // Without this the node reaches lowering as an unhandled expression and the
    // declaration it initialises silently keeps its zero value —
    // `let bad: float = {1., 2.};` compiled clean and printed 0, which is the
    // silent-wrong-answer shape of 3-2T arriving by a different route.
    if (isNodeType(node, "ListingLiteralASTNode") && !W.insideSymbolicOperand &&
        !W.enclosingDecl && !W.insideListingLiteral &&
        W.listingTarget.kind == ListingTarget::None) {
        C.error(node, "B0108", "a '{...}' listing is a compile-time value and cannot be "
                      "used as an ordinary expression; give the declaration a "
                      "'list', 'array', 'dynarray' or 'tuple' type, or use it as "
                      "the operand of a symbolic '@' operator or the body of an "
                      "'expr' declaration");
        return;
    }

    // `@table`, `@sum` and `@product` BIND their index, so their body has no
    // meaning until they run. Descending into it would evaluate a nested
    // operator against an unbound index — `@table[i = 0..2](@part(F, i))` would
    // report `i` as a non-constant before the binder ever executed. Their
    // evaluator reads the body itself, once per index, through termFromAst,
    // which handles a nested `@` by evaluating it in the environment that has
    // the index bound.
    //
    // Scoped to these three by name because it is their binding that justifies
    // it: for every other operator the child-first order is what makes nested
    // operators compose, and must not change.
    const bool bindsAnIndex =
        isNodeType(node, "SymbolicASTNode") &&
        [&] {
            const std::string op = scalarOf(node, "operation_name");
            return op == "table" || op == "sum" || op == "product";
        }();

    // BUCHAR/3-3: a `derive` BINDS its formals, so its body has no meaning until
    // the recipe runs — the same reason the three operators above have their body
    // skipped, and it is not a stylistic parallel but the identical hazard.
    //
    // Measured, because the failure is silent rather than loud. `isUnboundFormal`
    // reads `env.enclosingDecl`'s FORMALS to decide whether to defer an operator
    // over a still-free formal, and inside a body the enclosing declaration is the
    // `expr` binding being evaluated, whose FORMALS is null (a body local inherits
    // the derive's). So `@d[wrt = x](U)` would NOT defer here: it would
    // differentiate the symbol `U` with respect to the symbol `x`, fold to 0, and
    // REPLACE the body with `0.` permanently. Every instantiation would then
    // produce zero with no diagnostic anywhere.
    //
    // `runDerive` reads the body itself, once per binding site, with the formals
    // bound — so the body must reach it exactly as written.
    const bool bindsFormals = isNodeType(node, "DeriveDeclASTNode");

    // The one thing inside a skipped body that DOES run here (BUCHAR/3-2O): a
    // no-value operator standing as a body item, which asks about the recipe
    // rather than participating in it. Item-level only — see the helper.
    if (bindsFormals) runDeriveBodyEffects(node, C, W);
    // ... and what a body may declare (BUCHAR/3-23), checked here so a recipe
    // that no binding site replays is checked too.
    if (bindsFormals) checkDeriveBodyShape(node, C);

    // A group binding OWNS its right-hand side: the expansion in the parent frame
    // reads that call itself, because it needs all N outputs at once. Letting the
    // child walk reach it first would route a multi-output recipe through the
    // single-output path, which then (correctly) refuses it — so the group would
    // report "needs a group binding" while already being one.
    const bool ownsItsCall = isNodeType(node, "ExpressionGroupDeclASTNode");

    // A value declaration's TYPE syntax decides what shape a listing standing in
    // its VALUE takes (3-2V(c), DG-3-R). Read here, where TYPE and VALUE are
    // sibling children, and threaded into the VALUE subtree only.
    const bool isValueDecl = isNodeType(node, "LetValueDeclASTNode")
                          || isNodeType(node, "VarValueDeclASTNode");
    const bool isGroupedDecl = isNodeType(node, "GroupedValueDeclASTNode");
    const ListingTargetSpec declTarget =
        (isValueDecl || isGroupedDecl)
            ? classifyListingTarget(childOf(node, "TYPE"))
            : ListingTargetSpec{};
    // BUCHAR/3-29: an assignment's VALUE takes the shape its target's
    // declaration gives an initialiser, so `v = pair(2.5);` converts as
    // `var v: vector[float, 2] = pair(1.5);` does.
    const bool isAssignment = isNodeType(node, "AssignmentASTNode");
    const ListingTargetSpec assignTarget =
        isAssignment ? assignmentListingTarget(node, W.scope) : ListingTargetSpec{};

    // BUCHAR/3-2R. This node is a statement-list link when it holds a statement,
    // which is the same question the `@` placement rule asks below — so it is
    // asked once here and reused, rather than spelled a second way.
    //
    // Drained after the whole field loop, never inside it: the splice copies the
    // statement and the rest of the chain into their new links, and by then both
    // have been walked, so the copies carry the finished form and nothing the
    // loop still reads is replaced underneath it.
    for (const auto& f : node.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;

        BaseASTNode* child = nullptr;
        if (!node.getField(f.name, child) || !child) continue;

        if (bindsAnIndex && fieldNameIs(f.name, "operands")) continue;
        if (bindsFormals && fieldNameIs(f.name, "body")) continue;
        if (ownsItsCall && fieldNameIs(f.name, "body")) continue;

        const bool statementSlot =
            (isStmtItem && fieldNameIs(f.name, "stmt")) ||
            (W.topLevelChain && isSeqItem && fieldNameIs(f.name, "item"));

        WalkContext CW = W;
        CW.topLevelChain =
            (isProgram && fieldNameIs(f.name, "decls")) ||
            (W.topLevelChain && isSeqItem && fieldNameIs(f.name, "next"));

        if (statementSlot) {
            site.link = &node;
            site.itemField = isStmtItem ? "STMT" : "ITEM";
            CW.site = &site;
        }

        if (isValueDecl || isGroupedDecl) {
            const bool valueSlot = fieldNameIs(f.name, "value")
                                || fieldNameIs(f.name, "values");
            CW.listingTarget = valueSlot ? declTarget : ListingTargetSpec{};
        }
        if (isAssignment)
            CW.listingTarget =
                fieldNameIs(f.name, "value") ? assignTarget : ListingTargetSpec{};
        if (isNodeType(node, "ListingLiteralASTNode")) CW.insideListingLiteral = true;
        if (isNodeType(node, "DeriveDeclASTNode")) CW.insideDeriveDecl = true;

        // `NEXT` is the last child field of every link, and a link is no
        // operator, call, reference or listing, so none of the arms below
        // applies to it: walking it after this node is the same order.
        if (fieldNameIs(f.name, "next")) {
            chainNext = child;
            chainW = CW;
            continue;
        }

        rewrite(*child, C, CW);

        // Surfaces 2 and 3 (3-2V(c)): a listing that is not an `@` operator's
        // result still has to take the declared shape. Handled here rather than
        // at the child itself because materialising means REPLACING the node in
        // its parent's field, which only the parent can do.
        if (CW.listingTarget.kind != ListingTarget::None &&
            !CW.insideSymbolicOperand && !CW.insideListingLiteral) {
            if (auto shaped = materialiseListingValue(*child, C, CW)) {
                if (C.stage == Stage::Typed) eraseSubtreeFacts(*child, C.sem);
                node.setField(f.name, shaped);
                continue;
            }
        }

        // BUCHAR/3-3: a group binding becomes N ordinary `expr` declarations.
        // Handled here rather than at the child, because splicing means writing
        // into the parent's field and queueing on the parent's statement site —
        // neither of which a node can do to itself.
        if (isNodeType(*child, "ExpressionGroupDeclASTNode")) {
            if (!statementSlot) {
                C.error(*child, "a group binding 'expr {...} = ...' must stand as a "
                                "declaration of its own; it expands into one "
                                "declaration per target");
                continue;
            }
            // BUCHAR/3-23 (DG-3-23-A): the grammar leaves a target's formals
            // optional because a `derive` body refuses them. A body is skipped by
            // this walk, so every group reaching here stands outside one, where
            // the formals are the symbols the target's expression is written in.
            bool formalsNamed = true;
            for (const BaseASTNode* t = childOf(*child, "TARGETS"); t; t = childOf(*t, "NEXT")) {
                const BaseASTNode* target = childOf(*t, "ITEM");
                if (!target || childOf(*target, "FORMALS")) continue;
                formalsNamed = false;
                const BaseASTNode* nameNode = childOf(*target, "NAME");
                const std::string local = declaredName(*target);
                C.error(nameNode ? *nameNode : *target,
                        "'" + local + "' is a target of a group binding, so it names "
                        "its formals, the symbols its expression is written in: "
                        "write '" + local + "(...)'. Only inside a 'derive' body is "
                        "a target written without them");
            }
            if (!formalsNamed) continue;
            expandExpressionGroup(node, f.name, *child, site, C, CW);
            continue;
        }

        // The walk's other new trigger. Child-first like the operator case, so a
        // `derive` argument that is itself a derive call has already been expanded
        // by the time this one runs.
        if (const DeriveDecl* dv = calleeIsDerive(*child, CW.scope)) {
            if (auto expanded = expandDeriveCall(*child, *dv, C, CW)) {
                if (C.stage == Stage::Typed) eraseSubtreeFacts(*child, C.sem);
                node.setField(f.name, expanded);
            }
            continue;
        }

        // BUCHAR/3-5: an `expr` whose body is a compile-time string, in either
        // spelling. Ahead of the bare-reference expander below, so a
        // string-valued reference folds to its literal rather than becoming a
        // call that expander would have to unpick again.
        //
        // The structural fields are excluded here rather than inside, matching
        // the expander's own list: these are the slots that hold a bare,
        // role-less name which is not a value reference at all.
        if (!fieldNameIs(f.name, "name") && !fieldNameIs(f.name, "formals")
            && !fieldNameIs(f.name, "targets") && !fieldNameIs(f.name, "outputs")) {
            if (auto text = foldCompileTimeStringReference(*child, C, CW)) {
                const BaseASTNode* fresh = text.get();
                if (C.stage == Stage::Typed) eraseSubtreeFacts(*child, C.sem);
                node.setField(f.name, text);
                if (C.stage == Stage::Typed) bindStringLiteralFacts(*fresh, C.sem);
                continue;
            }
        }

        // BUCHAR/3-4 (SG1): a bare `expr` reference in ordinary value position.
        // At the parent for the same reason as the two arms above — replacing a
        // node means writing into the field that holds it.
        if (auto applied = expandBareSymbolicReference(f.name, *child, C, CW)) {
            if (C.stage == Stage::Typed) {
                eraseSubtreeFacts(*child, C.sem);
                // The replacement may now be a string literal (BUCHAR/3-5), and
                // a literal spliced in after resolve-types has no facts of its
                // own. Same order and same reason as the Replace arm below.
                const BaseASTNode* fresh = applied.get();
                node.setField(f.name, applied);
                bindStringLiteralFacts(*fresh, C.sem);
            } else {
                node.setField(f.name, applied);
            }
            continue;
        }

        if (!isNodeType(*child, "SymbolicASTNode")) continue;

        // Position before evaluation: an operator with a side effect standing in
        // the wrong place must not run, because running it is the thing that
        // would be observed.
        if (!placementOk(statementSlot, *child, C)) continue;

        RewriteOutcome outcome = evaluate(*child, C, CW);

        switch (outcome.action) {
            case Rewrite::LeaveStanding:
                // Failed, or deferred to the typed stage. A node left standing
                // has to survive ordinary semantics intact, so consume its enum
                // parameters before name resolution mistakes one for a variable.
                if (C.stage == Stage::Untyped && C.clean())
                    normalizeEnumParams(*child);
                break;

            case Rewrite::Defer:
                // Intended survivor: marked so the semantic backstop can tell it
                // from a node the VM lost. It is re-evaluated by termFromAst at
                // each instantiation, where the formals are bound.
                child->setField("deferred", std::string("true"));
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

// The rewrite walk over `node` and, when it is a link, the rest of its chain.
//
// BUCHAR/3-18: a chain is walked in a loop, not by recursion through `NEXT`.
// Recursing put one frame per element on the stack, and an 800-element literal
// overflowed it with no diagnostic, far below `@table`'s 4096-element limit.
// The sites are drained last link first, which is the order the recursion
// drained them in: each splice copies the rest of its chain, so the rest has
// to be in its final form first.
void rewrite(BaseASTNode& node, VM& C, WalkContext W) {
    std::vector<std::unique_ptr<StatementSite>> sites;
    for (BaseASTNode* link = &node; link; ) {
        sites.push_back(std::make_unique<StatementSite>());
        BaseASTNode* next = nullptr;
        WalkContext nextW;
        rewriteLink(*link, C, W, *sites.back(), next, nextW);
        link = next;
        W = nextW;
    }
    for (auto it = sites.rbegin(); it != sites.rend(); ++it) splicePending(**it);
}

// Drop every `derive` declaration from the tree (BUCHAR/3-3).
//
// A `derive` contributes no runtime code, so its declaration must not reach
// `build-scopes`. It cannot be erased where the rewrite walk meets it: the scope
// tree holds `declNode` pointers into it, bodies are read lazily through those,
// and a binding site may stand LATER in walk order than the declaration it uses.
// So the declarations stay alive for the whole walk and are dropped here, once
// nothing will read them again. Erasing during the walk would free a body a later
// binding site still has to read.
//
// The owning field is cleared rather than the chain relinked, which is what
// `Rewrite::Erase` already does for a statement-position operator: a null child is
// already what an absent declaration means to everything downstream.
void sweepDeriveDecls(BaseASTNode& node) {
    for (const auto& f : node.getFieldDescriptors()) {
        if (f.role != FieldRole::Child) continue;
        BaseASTNode* child = nullptr;
        if (!node.getField(f.name, child) || !child) continue;
        if (isNodeType(*child, "DeriveDeclASTNode")) {
            std::unique_ptr<BaseASTNode> nothing;
            node.setField(f.name, nothing);
            continue;
        }
        sweepDeriveDecls(*child);
    }
}

// BUCHAR/3-9: the modules a root imports, as the declarations that import them.
//
// Carrying the DECLARATION rather than the bare name is deliberate. BUCHAR/3-10
// adds `import <mod> as <alias>`, and the alias is a field on this node — so the
// authoritative `(name, alias)` pair arrives here already in hand, and the alias
// becomes an added binding rather than a reshaped reader.
std::vector<const BaseASTNode*> importDecls(const BaseASTNode& root) {
    std::vector<const BaseASTNode*> out;
    for (const BaseASTNode* link = childOf(root, "DECLS"); link;
         link = childOf(*link, "NEXT")) {
        const BaseASTNode* item = childOf(*link, "ITEM");
        if (item && isNodeType(*item, "UsesDeclarationASTNode")) out.push_back(item);
    }
    return out;
}

// The retained AST of module `name`, or null when it is not among them.
//
// `retainedModuleAsts` and `unitInitNames` are filled together by
// `resolve_module`, so they are parallel by index — but they are NOT equal in
// length while a module is being analysed: its name is pushed before its AST, so
// the name vector runs one entry ahead. Bounding the walk by the AST vector is
// what makes that window safe. It also stops a module from finding ITSELF here,
// which is the right answer: a self-import resolves nothing, and the circularity
// is diagnosed by module resolution.
const BaseASTNode* retainedModuleAst(::bucle::sem::Context& sem,
                                     const std::string& name) {
    for (std::size_t i = 0; i < sem.retainedModuleAsts.size(); ++i) {
        if (i >= sem.unitInitNames.size()) break;
        if (sem.unitInitNames[i] == name) return sem.retainedModuleAsts[i].get();
    }
    return nullptr;
}

} // namespace

// BUCHAR/3-6 Stage B: the `imports` scope.
//
// Builds a `DeclScope` tree for each retained module AST and binds every exported
// (non-`_`-prefixed) `derive` and `expr` name into one scope that will sit ABOVE
// the program's outer scope. The parent chain then gives shadowing for free: a
// local declaration of the same name is found first, because `lookupDerive` and
// `lookupSymbolic` stop at the innermost binding.
//
// THE LEXICAL RULE, and the reason each module gets its own tree rather than
// having its declarations copied into the importer's. `DeriveDecl::scope` and
// `SymbolicDecl::scope` record where a declaration was WRITTEN, and a body is
// resolved there. Pointing an imported declaration at its own module's tree is
// what stops an importer's names from capturing a module body's free symbols — a
// recipe means what it meant where it was written, across a boundary as within
// one file.
//
// A bare import contributes its exports to the established flat view. An
// aliased import contributes only a module binding, so its exports resolve
// through `alias.member`; alias/value conflicts are diagnosed instead of being
// assigned the scope's ordinary first-wins precedence.
//
// Read-only: the trees are built over the retained ASTs and only ever read. The
// rewrite below walks its own root alone, so no importer can mutate a module AST
// that other importers share.
//
// BUCHAR/3-9: built for the root that is being compiled, program OR module, and
// from that root's OWN imports.
//
// 3-6B bound every retained module, which was indistinguishable from binding the
// direct imports only while no module imported another. It stops being so the
// moment one does: `retainedModuleAsts` is a flat vector recording which modules
// exist, not which imported which, so binding all of it would resolve a name the
// root never imported - which COMPILES, and is therefore worse than the failure
// it replaces. The edges are recovered by reading each root's own `uses` chain
// here, at the moment the scope is built, rather than by recording a graph on
// the core `sem::Context` that every language would carry and both parity
// mechanisms would have to preserve.
DeclScope* buildImportsScope(::bucle::sem::Context& sem, VM& C, const BaseASTNode& root) {
    DeclScope* imports = C.newScope(nullptr);
    std::map<std::string, const DeclScope*> directModules;
    for (const BaseASTNode* importDecl : importDecls(root)) {
        const std::string moduleName =
            ::bucle::langs::buchar::sem::module_path_text(*importDecl);
        if (moduleName.empty()) continue;
        auto cached = C.moduleTops.find(moduleName);
        if (cached != C.moduleTops.end()) {
            directModules[moduleName] = cached->second;
            continue;
        }
        if (!C.modulesBuilding.insert(moduleName).second) continue;
        const BaseASTNode* moduleAst = retainedModuleAst(sem, moduleName);
        if (!moduleAst) {
            C.modulesBuilding.erase(moduleName);
            continue;   // unresolved: already diagnosed by resolution
        }
        DeclScope* moduleScope = C.newScope(buildImportsScope(sem, C, *moduleAst));
        buildScopeTree(*moduleAst, *moduleScope, C);
        // A module root is a `ProgramASTNode`, which introduces a scope, so its
        // top-level declarations bind in the scope the ROOT opened rather than in
        // the one handed to `buildScopeTree`. Harvest from there.
        const DeclScope* top = moduleScope;
        const auto scopeIt = C.scopeOf.find(moduleAst);
        if (scopeIt != C.scopeOf.end() && scopeIt->second) top = scopeIt->second;

        C.moduleTops[moduleName] = top;
        C.modulesBuilding.erase(moduleName);
        directModules[moduleName] = top;
    }

    // Bare imports preserve their established flat-only meaning. Aliased
    // imports deliberately contribute nothing to this flat scope.
    for (const BaseASTNode* importDecl : importDecls(root)) {
        if (!scalarOf(*importDecl, "alias").empty()) continue;
        const std::string moduleName =
            ::bucle::langs::buchar::sem::module_path_text(*importDecl);
        auto moduleIt = directModules.find(moduleName);
        if (moduleIt == directModules.end() || !moduleIt->second) continue;
        const DeclScope* top = moduleIt->second;

        for (const auto& entry : top->derives) {
            const std::string& name = entry.first;
            if (name.empty() || name[0] == '_') continue;
            if (imports->bindings.count(name)) continue;
            imports->bindings[name] = BindingKind::Derive;
            imports->derives.emplace(name, entry.second);
        }
        // Exported `expr` names are bound too, because a `derive` argument may be
        // written in terms of one: `Grad(model(t, k), t)` needs `model` to resolve
        // while the argument is being read into a term. This does not disturb the
        // ordinary imported-`expr` path from Stage A, which runs through semantics
        // and lowering rather than through the VM.
        for (const auto& entry : top->symbolic) {
            const std::string& name = entry.first;
            if (name.empty() || name[0] == '_') continue;
            if (imports->bindings.count(name)) continue;
            imports->bindings[name] = BindingKind::Symbolic;
            imports->symbolic.emplace(name, entry.second);
        }
    }

    // Qualified imports bind a namespace, not a value. Install them after the
    // flat view so alias/export conflicts are diagnosed instead of assigned a
    // first-wins precedence.
    for (const BaseASTNode* importDecl : importDecls(root)) {
        const std::string alias = scalarOf(*importDecl, "alias");
        if (alias.empty()) continue;
        const std::string moduleName =
            ::bucle::langs::buchar::sem::module_path_text(*importDecl);
        auto moduleIt = directModules.find(moduleName);
        if (moduleIt == directModules.end() || !moduleIt->second) continue;
        if (imports->modules.count(alias)) {
            C.error(*importDecl, "B0068", "duplicate module alias '" + alias + "'");
            continue;
        }
        if (imports->bindings.count(alias)) {
            C.error(*importDecl, "module alias '" + alias
                + "' conflicts with an imported value of the same name");
        }
        imports->bindings[alias] = BindingKind::Module;
        imports->modules.emplace(
            alias, ModuleBinding{moduleName, importDecl, moduleIt->second});
    }
    return imports;
}

void validateAliasValueCollisions(const DeclScope& imports, VM& C) {
    if (imports.modules.empty()) return;
    auto belongsToRoot = [&](const DeclScope* scope) {
        for (const DeclScope* current = scope; current; current = current->parent) {
            if (current == &imports) return true;
        }
        return false;
    };
    auto checkName = [&](const std::string& name, const BaseASTNode* at) {
        if (!at || name.empty() || !imports.modules.count(name)) return;
        C.error(*at, "B0071", "value name '" + name
            + "' conflicts with module alias '" + name + "'");
    };

    // Only compile-time declarations need an early check: they participate in
    // this VM's lookup before ordinary semantics runs. The semantic alias hook
    // checks every ordinary value/function/parameter/local after declaration
    // collection. Reading the VM's already-built scope tree avoids a second AST
    // traversal and excludes declarations belonging to retained modules.
    for (const auto& owned : C.scopePool) {
        const DeclScope* scope = owned.get();
        if (!scope || scope == &imports || !belongsToRoot(scope)) continue;
        for (const auto& [name, decl] : scope->symbolic)
            checkName(name, decl.declNode);
        for (const auto& [name, decl] : scope->derives)
            checkName(name, decl.declNode);
    }
}

bool SymbolicEliminatePass::run(BaseASTNode& root, ::bucle::passes::ASTPassContext& ctx) {
    if (!ctx.sem) return true;
    VM C(*ctx.sem, Stage::Untyped);
    DeclScope* imports = buildImportsScope(*ctx.sem, C, root);
    DeclScope* outer = C.newScope(imports);
    buildScopeTree(root, *outer, C);
    validateAliasValueCollisions(*imports, C);
    if (!C.clean()) return false;
    WalkContext W;
    W.scope = outer;
    rewrite(root, C, W);
    // Unconditional, so both compilation modes produce the same tree even on a
    // failing compile (P6). The scope tree dies with `C` immediately below, so
    // this is the last point at which a `derive` body is reachable.
    sweepDeriveDecls(root);
    // Report only on diagnostics this pass produced: earlier bridge passes share
    // the same context, and their errors are not this pass's to act on.
    return C.clean();
}

// BUCHAR/3-6. Identical to `run` above except that it does not sweep — see the
// header for why a retained module AST must keep its `derive` declarations.
bool SymbolicEliminatePass::runOnRetainedModule(BaseASTNode& root,
                                                ::bucle::sem::Context& sem) {
    VM C(sem, Stage::Untyped);
    // BUCHAR/3-9: a module gets an imports scope exactly as the program does, so
    // a recipe can be layered on a recipe. Without a parent here the module saw
    // none of its own imports: the call stood unrewritten into ordinary
    // semantics, and the first pass to look at it reported something unrelated
    // about one of the recipe's formals.
    //
    // The scope is built from THIS module's imports, not from everything
    // retained, so a name it never imported does not resolve in it. Its own
    // dependencies are already there to be found: `resolve_module` recurses
    // depth-first, so every module this one imports is parsed, analysed and
    // retained before this call.
    DeclScope* imports = buildImportsScope(sem, C, root);
    DeclScope* outer = C.newScope(imports);
    buildScopeTree(root, *outer, C);
    validateAliasValueCollisions(*imports, C);
    if (!C.clean()) return false;
    WalkContext W;
    W.scope = outer;
    rewrite(root, C, W);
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
    WalkContext W;
    W.scope = outer;
    rewrite(root, C, W);
    return C.clean();
}

void SymbolicRenderPass::registerFactory() {
    ::bucle::passes::registerAstPassFactory(
        "BucharSymbolicRenderAST",
        []() { return std::make_unique<SymbolicRenderPass>(); });
}

} // namespace bucle::langs::buchar::symbolic
