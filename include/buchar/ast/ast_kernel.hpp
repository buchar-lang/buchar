// =============================================
// File: include\buchar\ast\ast_kernel.hpp
// =============================================
// This file is part of the Buchar project (c) 1995-2025 North Bohemian Computing Factory
// Buchar's Universal Computational Hammer for Analysis and Research

#ifndef BUCHAR_AST_KERNEL_HPP
#define BUCHAR_AST_KERNEL_HPP

#include <string>
#include <vector>
#include <functional>
#include <type_traits>
#include <utility>
#include <algorithm>  // for std::transform
#include <cctype>     // for std::tolower
#include "buchar/lexer/lexer_kernel.hpp"

namespace buchar::ast {

// Small helper: make a lowercase copy (ASCII; adjust if you need locale-aware)
inline std::string ast_lower_copy(std::string s) {
    std::transform(s.begin(), s.end(), s.begin(), [](unsigned char ch){ return static_cast<char>(std::tolower(ch)); });
    return s;
}

// Forward-declare a helper implemented in ast_kernel.cpp
unsigned _ast_impl_nextTypeId();

// -----------------------------------------------------------------------------
// Field role metadata (lightweight, optional)
// -----------------------------------------------------------------------------
enum class FieldRole { Auto, Scalar, Child };

// -----------------------------------------------------------------------------
// 1) FieldDescriptor: supports both string-based and typed set/get
//    (+ role metadata; defaults to Auto for full backward compatibility)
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
// 2) BaseASTNode base class
// -----------------------------------------------------------------------------
class BaseASTNode {
public:
    virtual ~BaseASTNode() = default;

    // ------------------------ Token plumbing (public API) ---------------------
    // Copy full token (incl. lexeme).
    buchar::lex::Token getToken() const noexcept { return token_; }
    bool hasToken() const noexcept { return tokenSet_; }
    void setToken(const buchar::lex::Token& t);

    // Cheap fine-grained setters (no string copy unless you set the lexeme elsewhere).
    void setTokenId(buchar::lex::TokenId id) noexcept;
    void setTokenKind(buchar::lex::TokenKind k) noexcept;
    void setSourceLoc(const buchar::lex::SourceLocation& loc) noexcept;
    void setLexeme(std::string s);

    // Move/adopt full token (moves lexeme and fields; source token is consumed).
    void adoptToken(buchar::lex::Token&& t) noexcept;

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

private:
    buchar::lex::Token token_{};
    bool tokenSet_ = false;
};

// -----------------------------------------------------------------------------
// 3) ReflectableASTNode CRTP helper
//    - Ensures all descriptor names are LOWERCASED exactly once.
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
};

} // namespace buchar::ast

#endif //BUCHAR_AST_KERNEL_HPP
