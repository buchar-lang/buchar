// =============================================
// File: src/gen/gen_common.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/gen/gen_common.hpp>

#include <cctype>
#include <cstdio>
#include <sstream>
#include <vector>

namespace bucle::gen {

std::string to_public_include_path(std::string path) {
    for (char& c : path) if (c == '\\') c = '/';
    const std::string needle = "/include/";
    const auto pos = path.find(needle);
    if (pos != std::string::npos) return path.substr(pos + needle.size());
    const auto lastSlash = path.find_last_of('/');
    if (lastSlash != std::string::npos && lastSlash + 1 < path.size())
        return path.substr(lastSlash + 1);
    return path;
}

std::string ns_open(const std::string& ns) {
    std::ostringstream oss;
    std::vector<std::string> parts;
    for (std::size_t i = 0; i < ns.size();) {
        std::size_t j = ns.find("::", i);
        if (j == std::string::npos) { parts.push_back(ns.substr(i)); break; }
        parts.push_back(ns.substr(i, j - i));
        i = j + 2;
    }
    if (parts.empty()) parts.push_back(ns);
    for (const auto& p : parts) if (!p.empty()) oss << "namespace " << p << " { ";
    return oss.str();
}

std::string ns_close(const std::string& ns) {
    std::size_t n = 1;
    for (std::size_t pos = 0;;) {
        pos = ns.find("::", pos);
        if (pos == std::string::npos) break;
        ++n; pos += 2;
    }
    std::ostringstream oss;
    for (std::size_t i = 0; i < n; ++i) oss << "} ";
    return oss.str();
}

std::string cxx_escape(std::string_view s) {
    std::string out;
    out.reserve(s.size() + 8);
    for (const unsigned char ch : s) {
        switch (ch) {
            case '\\': out += "\\\\"; break;
            case '\"': out += "\\\""; break;
            case '\n': out += "\\n";  break;
            case '\r': out += "\\r";  break;
            case '\t': out += "\\t";  break;
            default:
                if (ch < 0x20) {
                    char buf[5];
                    std::snprintf(buf, sizeof(buf), "\\x%02X", ch);
                    out += buf;
                } else {
                    out.push_back(static_cast<char>(ch));
                }
        }
    }
    return out;
}

std::string cxx_string_literal(std::string_view s) {
    std::string out;
    out.reserve(s.size() + 10);
    out.push_back('"');
    out += cxx_escape(s);
    out.push_back('"');
    return out;
}

std::string sanitize_ident(const std::string& s) {
    std::string out;
    out.reserve(s.size() + 8);
    for (const char ch : s)
        out.push_back((std::isalnum(static_cast<unsigned char>(ch)) || ch == '_') ? ch : '_');
    if (out.empty() || std::isdigit(static_cast<unsigned char>(out[0])))
        out.insert(out.begin(), '_');
    return out;
}

std::string make_guard(std::string s) {
    for (char& ch : s) {
        const unsigned char u = static_cast<unsigned char>(ch);
        ch = std::isalnum(u) ? static_cast<char>(std::toupper(u)) : '_';
    }
    return s;
}

} // namespace bucle::gen
