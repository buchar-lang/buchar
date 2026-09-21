// =============================================
// File: include\bucle\util\json_wrapper.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#ifndef BUCLE_UTIL_JSON_HPP
#define BUCLE_UTIL_JSON_HPP

#include <string>
#include <string_view>
#include <optional>
#include <vector>

// Backend: nlohmann/json (single-header). Put it in third_party/nlohmann/json.hpp
// and ensure your build adds 'third_party' to the include paths.
#include <nlohmann/json.hpp>

namespace bucle::util::json {

/// Public JSON value type (kept as an alias for now; we can swap backends later).
using Json = nlohmann::json;

/// Load a JSON document from file.
/// - Returns true on success; false and fills *err on error.
/// - On success, 'out' is replaced.
bool load_file(const std::string& path, Json& out, std::string* err = nullptr);

/// Save a JSON document to file.
/// - Creates parent directories if needed.
/// - 'indent' controls pretty-print (use 0 for compact).
/// - Returns true on success; false and fills *err on error.
bool save_file(const std::string& path, const Json& j, int indent = 2, std::string* err = nullptr);

/// Parse JSON from a string.
bool parse_string(std::string_view text, Json& out, std::string* err = nullptr);

/// Serialize JSON to a string.
std::string to_string(const Json& j, int indent = 2);

/// Return a human-friendly type name for diagnostics ("object", "array", "string", ...).
std::string type_name(const Json& j);

/// Find a nested value using a dotted path with optional array indices.
/// Examples: "a.b", "a.items[0].name"
/// - Returns nullptr if the path doesn’t exist or types don’t match the path.
const Json* find(const Json& root, std::string_view dotted);

/// Mutable version of find(). If create_missing=true, missing OBJECT keys are
/// created along the path as empty objects (arrays are NOT auto-created).
Json* find(Json& root, std::string_view dotted, bool create_missing);

/// Typed getter via dotted path. Returns std::nullopt on not found / bad type.
/// Example: auto v = get<int>(j, "toolchain.version");
template <class T>
std::optional<T> get(const Json& root, std::string_view dotted);

/// Convenience: get a vector<string> from a dotted path if it’s an array of strings.
std::optional<std::vector<std::string>> get_string_array(const Json& root, std::string_view dotted);

/// Check that all required top-level keys exist (object only).
/// Returns true if all present; otherwise false and fills *err with a message.
bool require_keys(const Json& obj, std::initializer_list<std::string_view> keys, std::string* err = nullptr);

} // namespace bucle::util::json

// -------------------- template impls --------------------
namespace bucle::util::json {

template <class T>
std::optional<T> get(const Json& root, std::string_view dotted) {
    if (const Json* p = find(root, dotted)) {
        try {
            return p->get<T>();
        } catch (...) {
            return std::nullopt;
        }
    }
    return std::nullopt;
}

} // namespace bucle::util::json

#endif // BUCLE_UTIL_JSON_HPP
