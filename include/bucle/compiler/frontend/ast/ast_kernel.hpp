// =============================================
// File: include\bucle\ast\ast_kernel.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_AST_KERNEL_HPP
#define BUCLE_AST_KERNEL_HPP

#include <string>
#include <vector>
#include <functional>
#include <type_traits>
#include <utility>
#include <algorithm>  // for std::transform
#include <cctype>     // for std::tolower
#include <bucle/compiler/frontend/lexer/lexer_kernel.hpp>

namespace bucle::ast {

// -----------------------------------------------------------------------------    
// Small helper: make a lowercase copy (ASCII; adjust if you need locale-aware)
// -----------------------------------------------------------------------------
inline std::string ast_lower_copy(std::string s) {
    std::transform(s.begin(), s.end(), s.begin(), [](unsigned char ch){ return static_cast<char>(std::tolower(ch)); });
    return s;
}

// -----------------------------------------------------------------------------
// Forward-declare a helper implemented in ast_kernel.cpp
// -----------------------------------------------------------------------------
unsigned _ast_impl_nextTypeId();

// -----------------------------------------------------------------------------
// Field role metadata (lightweight, optional)
// -----------------------------------------------------------------------------
enum class FieldRole { Auto, Scalar, Child };

// -----------------------------------------------------------------------------
// FieldDescriptor: supports both string-based and typed set/get
// (+ role metadata; defaults to Auto for full backward compatibility)
// -----------------------------------------------------------------------------
struct FieldDescriptor {
    std::string name; // stored in LOWERCASE
    std::function<void(void*, const std::string&)> setterStr;
    std::function<bool(void*, std::string&)> getterStr;
    std::function<void(void*, void*)> setterAny;
    std::function<bool(void*, void*&)> getterAny;

    FieldRole role = FieldRole::Auto; // NEW: optional hint
};

// -----------------------------------------------------------------------------
// Forward decl so IAstVisitor can mention BaseASTNode
// -----------------------------------------------------------------------------
class BaseASTNode;

// -----------------------------------------------------------------------------
// visitor interface (purely typed, no dependencies)
// -----------------------------------------------------------------------------
struct IAstVisitor {
    virtual ~IAstVisitor() = default;
    // Single polymorphic entry point; language visitors down-dispatch as they like.
    virtual void visit(const BaseASTNode&) {}
    // Language layers can (optionally) add more-specific overloads in derived visitors:
    //   void visit(const MyConcreteNode&);
};

// -----------------------------------------------------------------------------
// BaseASTNode base class
// -----------------------------------------------------------------------------
class BaseASTNode {
public:
    virtual ~BaseASTNode() = default;

    // ------------------------ Token plumbing (public API) ---------------------
    // Copy full token (incl. lexeme).
    bucle::lex::Token getToken() const noexcept { return token_; }
    bool hasToken() const noexcept { return tokenSet_; }
    void setToken(const bucle::lex::Token& t);

    // Cheap fine-grained setters (no string copy unless you set the lexeme elsewhere).
    void setTokenId(bucle::lex::TokenId id) noexcept;
    void setTokenKind(bucle::lex::TokenKind k) noexcept;
    void setSourceLoc(const bucle::lex::SourceLocation& loc) noexcept;
    void setLexeme(std::string s);

    // Move/adopt full token (moves lexeme and fields; source token is consumed).
    void adoptToken(bucle::lex::Token&& t) noexcept;

    // Where the construct's closing keyword stands (`end`, `until`, `::`).
    // The grammar records it with ENDTOKEN<Reg>; it is no field, so AST dumps
    // and the AST contract never see it. The formatter places a comment
    // written before the closer from it (BUCLE/FMT-7).
    bucle::lex::SourceLocation getEndLoc() const noexcept { return endLoc_; }
    bool hasEndLoc() const noexcept { return endLocSet_; }
    void setEndLoc(const bucle::lex::SourceLocation& loc) noexcept;

    // Each derived node provides its descriptors via CRTP (see ReflectableASTNode).
    // NOTE: In this implementation, descriptor names are normalized to LOWERCASE
    // when the list is first constructed. All lookups compare on lowercase keys.
    virtual const std::vector<FieldDescriptor>& getFieldDescriptors() const = 0;

    // tiny runtime kind id (0 = unknown if not overridden)
    virtual unsigned nodeTypeId() const { return 0; }

    // existing string-based API
    bool setFieldStr(const std::string& key, const std::string& text);
    bool getFieldStr(const std::string& key, std::string& out) const;

    // existing typed API
    template<typename T>
    bool setField(const std::string& key, const T& value) {
        const std::string keyL = ast_lower_copy(key);           // <<< normalize
        for (auto& f : getFieldDescriptors()) {
            if (f.name == keyL) {
                if constexpr(std::is_same_v<T, std::string>) {
                    return setFieldStr(keyL, value);            // pass lowercase key
                } else if constexpr(std::is_arithmetic_v<T>) {
                    // For double fields, bypass the std::to_string round-trip:
                    // std::to_string uses "%.6f" which loses significant digits
                    // for small values (e.g. 3.33564095e-3 → "0.003336").
                    if constexpr(std::is_same_v<T, double>) {
                        if (f.role == FieldRole::Scalar) {
                            f.setterAny((void*)this, (void*)std::addressof(value));
                            return true;
                        }
                    }
                    return setFieldStr(keyL, std::to_string(value));
                } else {
                    f.setterAny((void*)this, (void*)std::addressof(value));
                    return true;
                }
            }
        }
        return false;
    }

    template<typename T>
    bool getField(const std::string& key, T& out) const {
        const std::string keyL = ast_lower_copy(key);           // <<< normalize
        for (auto& f : getFieldDescriptors()) {                 // names are lowercase
            if (f.name != keyL) continue;

            if constexpr(std::is_same_v<T, std::string>) {
                return getFieldStr(keyL, out);                  // pass lowercase key
            }
            else if constexpr(std::is_arithmetic_v<T>) {
                // For double fields, bypass the std::to_string round-trip:
                // getterStr calls std::to_string which uses "%.6f" and loses
                // significant digits for small values (e.g. 3.33564095e-3 →
                // "0.003336"). Read the stored double directly via getterAny.
                if constexpr(std::is_same_v<T, double>) {
                    if (f.role == FieldRole::Scalar) {
                        void* rawPtr = nullptr;
                        if (f.getterAny(const_cast<BaseASTNode*>(this), rawPtr) && rawPtr) {
                            out = *static_cast<double*>(rawPtr);
                            return true;
                        }
                    }
                }
                std::string tmp;
                if (!getFieldStr(keyL, tmp)) return false;
                if constexpr(std::is_integral_v<T>)
                    out = static_cast<T>(std::stoll(tmp));
                else
                    out = static_cast<T>(std::stold(tmp));
                return true;
            }
            else {
                // pointer‐or‐object case
                void* rawPtr = nullptr;
                if (!f.getterAny(const_cast<BaseASTNode*>(this), rawPtr))
                    return false;

                if constexpr (std::is_pointer_v<T>) {
                    // rawPtr already points to the stored object
                    out = static_cast<T>(rawPtr);
                }
                else {
                    // non‐pointer user type
                    out = *static_cast<T*>(rawPtr);
                }
                return true;
            }
        }
        return false;
    }

    // -------------------------------------------------------------------------
    // Generic traversal layer (visitor-based)
    // -------------------------------------------------------------------------
    struct VisitCtl { enum Action { Continue, SkipChildren, Stop }; };

    struct TraversalOptions {
        int maxDepth = -1; // -1 = unlimited
        // return false to skip a field entirely
        std::function<bool(const BaseASTNode&, const FieldDescriptor&)> fieldFilter;
        bool stableFieldOrder = false; // keep false unless you want sorting by name

        // <-- explicit default ctor avoids the clang-cl/MSVC issue
        TraversalOptions() noexcept : maxDepth(-1), fieldFilter(nullptr), stableFieldOrder(false) {}
    };

    struct IVisitor {
        virtual VisitCtl::Action pre (const BaseASTNode& node, int depth) { return VisitCtl::Continue; }
        virtual void scalar(const BaseASTNode& node, std::string_view field, std::string_view value, int depth) {}
        virtual void edge(const BaseASTNode& node, std::string_view field, const BaseASTNode& child, int depth) {}
        virtual void post (const BaseASTNode& node, int depth) {}
        virtual ~IVisitor() = default;
    };

    void traverse(IVisitor& v, const TraversalOptions& opt = TraversalOptions{}) const;

    // -------------------------------------------------------------------------
    // AST to BIR traversal layer (visitor-based)
    // -------------------------------------------------------------------------

    virtual void accept(IAstVisitor& v) const = 0;

private:
    bucle::lex::Token token_{};
    bool tokenSet_ = false;
    bucle::lex::SourceLocation endLoc_{};
    bool endLocSet_ = false;
};

// -----------------------------------------------------------------------------
// ReflectableASTNode CRTP helper
//  - Ensures all descriptor names are LOWERCASED exactly once.
// -----------------------------------------------------------------------------
template<typename Derived>
class ReflectableASTNode : public BaseASTNode {
public:
    const std::vector<FieldDescriptor>& getFieldDescriptors() const override {
        return Derived::fieldList();
    }

    // unique, stable id per Derived type
    unsigned nodeTypeId() const override { return staticTypeId(); }
    static unsigned staticTypeId() {
        static const unsigned id = _ast_impl_nextTypeId(); // increments once per T
        return id;
    }

    static const std::vector<FieldDescriptor>& fieldList() {
        static std::vector<FieldDescriptor> _fields;
        if (_fields.empty()) {
            Derived::initFieldDescriptors(_fields);     // user fills names (any case)
            // Normalize names to lowercase ONCE
            for (auto& fd : _fields) {
                fd.name = ast_lower_copy(fd.name);
            }
        }
        return _fields;
    }

    virtual void accept(IAstVisitor& v) const override {
        v.visit(static_cast<const Derived&>(*this)); // calls into IAstVisitor API
    }
};

} // namespace bucle::ast

#endif //BUCLE_AST_KERNEL_HPP
