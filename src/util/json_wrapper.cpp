// =============================================
// File: src\util\json_wrapper.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/util/json_wrapper.hpp>

#include <filesystem>
#include <fstream>
#include <sstream>

namespace fs = std::filesystem;

namespace bucle::util::json {

namespace {

// ---------- small utilities ----------

static bool read_text_file(const std::string& path, std::string& out, std::string* err) {
    std::ifstream in(path, std::ios::binary);
    if (!in) {
        if (err) *err = "Failed to open for read: " + path;
        return false;
    }
    std::ostringstream ss;
    ss << in.rdbuf();
    if (!in.good() && !in.eof()) {
        if (err) *err = "Failed to read file: " + path;
        return false;
    }
    out = ss.str();
    return true;
}

static bool ensure_parent_dir(const fs::path& p, std::string* err) {
    const fs::path dir = p.parent_path();
    if (dir.empty()) return true;
    std::error_code ec;
    if (fs::exists(dir)) return true;
    if (!fs::create_directories(dir, ec)) {
        if (err) *err = "Failed to create directory: " + dir.string() + " (" + ec.message() + ")";
        return false;
    }
    return true;
}

// Tokenizer for dotted-path with optional [index] segments.
// Supports keys with [ and ] only if they’re not used as path syntax (i.e., no escaping).
struct PathToken {
    enum class Kind { Key, Index } kind{};
    std::string key;  // when Kind::Key
    std::size_t index{0}; // when Kind::Index
};

static std::vector<PathToken> tokenize_path(std::string_view dotted) {
    std::vector<PathToken> out;
    std::string cur;
    for (std::size_t i = 0; i < dotted.size();) {
        char c = dotted[i];
        if (c == '.') {
            if (!cur.empty()) {
                out.push_back(PathToken{PathToken::Kind::Key, cur, 0});
                cur.clear();
            }
            ++i;
        } else if (c == '[') {
            if (!cur.empty()) {
                out.push_back(PathToken{PathToken::Kind::Key, cur, 0});
                cur.clear();
            }
            // parse number until ']'
            ++i;
            std::size_t num = 0, digits = 0;
            while (i < dotted.size() && std::isdigit(static_cast<unsigned char>(dotted[i]))) {
                num = num * 10 + (dotted[i] - '0');
                ++i; ++digits;
            }
            if (i >= dotted.size() || dotted[i] != ']' || digits == 0) {
                // malformed; push a broken token to cause a find() failure later
                out.clear();
                return out;
            }
            ++i; // skip ']'
            out.push_back(PathToken{PathToken::Kind::Index, {}, num});
        } else {
            cur.push_back(c);
            ++i;
        }
    }
    if (!cur.empty()) out.push_back(PathToken{PathToken::Kind::Key, cur, 0});
    return out;
}

} // namespace

// -------------------- public API --------------------

bool load_file(const std::string& path, Json& out, std::string* err) {
    std::string text;
    if (!read_text_file(path, text, err)) return false;
    try {
        out = Json::parse(text);
        return true;
    } catch (const std::exception& e) {
        if (err) *err = std::string("JSON parse error in '") + path + "': " + e.what();
        return false;
    }
}

bool save_file(const std::string& path, const Json& j, int indent, std::string* err) {
    fs::path p(path);
    if (!ensure_parent_dir(p, err)) return false;

    std::ofstream out(path, std::ios::binary | std::ios::trunc);
    if (!out) {
        if (err) *err = "Failed to open for write: " + path;
        return false;
    }
    out << j.dump(indent);
    if (!out.good()) {
        if (err) *err = "Failed to write: " + path;
        return false;
    }
    return true;
}

bool parse_string(std::string_view text, Json& out, std::string* err) {
    try {
        out = Json::parse(text);
        return true;
    } catch (const std::exception& e) {
        if (err) *err = std::string("JSON parse error: ") + e.what();
        return false;
    }
}

std::string to_string(const Json& j, int indent) {
    return j.dump(indent);
}

std::string type_name(const Json& j) {
    using nlohmann::json;
    switch (j.type()) {
        case json::value_t::null:        return "null";
        case json::value_t::object:      return "object";
        case json::value_t::array:       return "array";
        case json::value_t::string:      return "string";
        case json::value_t::boolean:     return "boolean";
        case json::value_t::number_integer:   return "integer";
        case json::value_t::number_unsigned:  return "unsigned";
        case json::value_t::number_float:     return "float";
        case json::value_t::binary:      return "binary";
        case json::value_t::discarded:   return "discarded";
    }
    return "unknown";
}

const Json* find(const Json& root, std::string_view dotted) {
    if (dotted.empty()) return &root;
    auto toks = tokenize_path(dotted);
    if (toks.empty()) return nullptr;

    const Json* cur = &root;
    for (const auto& t : toks) {
        if (t.kind == PathToken::Kind::Key) {
            if (!cur->is_object()) return nullptr;
            auto it = cur->find(t.key);
            if (it == cur->end()) return nullptr;
            cur = &(*it);
        } else {
            // index
            if (!cur->is_array()) return nullptr;
            if (t.index >= cur->size()) return nullptr;
            cur = &((*cur)[t.index]);
        }
    }
    return cur;
}

Json* find(Json& root, std::string_view dotted, bool create_missing) {
    if (dotted.empty()) return &root;
    auto toks = tokenize_path(dotted);
    if (toks.empty()) return nullptr;

    Json* cur = &root;
    for (std::size_t i = 0; i < toks.size(); ++i) {
        const auto& t = toks[i];
        if (t.kind == PathToken::Kind::Key) {
            if (!cur->is_object()) return nullptr;
            auto it = cur->find(t.key);
            if (it == cur->end()) {
                if (!create_missing) return nullptr;
                // create an empty object at this key
                (*cur)[std::string(t.key)] = Json::object();
                cur = &((*cur)[std::string(t.key)]);
            } else {
                cur = &(*it);
            }
        } else {
            // index
            if (!cur->is_array()) return nullptr;
            if (t.index >= cur->size()) return nullptr; // we don't grow arrays
            cur = &((*cur)[t.index]);
        }
    }
    return cur;
}

std::optional<std::vector<std::string>> get_string_array(const Json& root, std::string_view dotted) {
    if (const Json* p = find(root, dotted)) {
        if (!p->is_array()) return std::nullopt;
        std::vector<std::string> out;
        out.reserve(p->size());
        for (const auto& el : *p) {
            if (!el.is_string()) return std::nullopt;
            out.push_back(el.get<std::string>());
        }
        return out;
    }
    return std::nullopt;
}

bool require_keys(const Json& obj, std::initializer_list<std::string_view> keys, std::string* err) {
    if (!obj.is_object()) {
        if (err) *err = "JSON is not an object (found " + type_name(obj) + ")";
        return false;
    }
    for (auto k : keys) {
        if (!obj.contains(std::string(k))) {
            if (err) *err = "Missing required key: " + std::string(k);
            return false;
        }
    }
    return true;
}

} // namespace bucle::util::json
