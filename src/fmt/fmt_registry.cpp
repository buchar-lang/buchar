// =============================================
// File: src/fmt/fmt_registry.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUCLE's Unified Chassis for Language Engineering

#include <bucle/fmt/fmt_registry.hpp>

#include <unordered_map>

namespace bucle::fmt {

namespace {

std::unordered_map<std::string, FormatterFn>& fmt_registry() {
    static std::unordered_map<std::string, FormatterFn> s_map;
    return s_map;
}

std::unordered_map<std::string, DefaultsFn>& defaults_registry() {
    static std::unordered_map<std::string, DefaultsFn> s_map;
    return s_map;
}

} // namespace

void registerLanguageFormatter(std::string_view lang_key, FormatterFn fn) {
    fmt_registry()[std::string(lang_key)] = std::move(fn);
}

void registerLanguageFormatterDefaults(std::string_view lang_key, DefaultsFn fn) {
    defaults_registry()[std::string(lang_key)] = std::move(fn);
}

const FormatterFn* getLanguageFormatter(std::string_view lang_key) {
    auto& m = fmt_registry();
    auto it = m.find(std::string(lang_key));
    return (it != m.end()) ? &it->second : nullptr;
}

const DefaultsFn* getLanguageFormatterDefaults(std::string_view lang_key) {
    auto& m = defaults_registry();
    auto it = m.find(std::string(lang_key));
    return (it != m.end()) ? &it->second : nullptr;
}

} // namespace bucle::fmt
