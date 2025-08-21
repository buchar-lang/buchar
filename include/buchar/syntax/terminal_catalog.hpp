#ifndef BUCHAR_SYNTAX_TERMINAL_CATALOG_HPP
#define BUCHAR_SYNTAX_TERMINAL_CATALOG_HPP

#include <string>
#include <vector>
#include <unordered_map>

namespace buchar::syntax {

// One canonical record per unique spelling (first-seen wins).
struct TerminalRecord {
    std::string spelling;              // e.g. "begin", "+", ":="
    std::string canonicalName;         // generator-friendly token name (policy below)
    int         id = -1;               // if <0 → auto-assign in builder
    std::vector<std::string> occur_contexts; // optional: where it was seen (rule names, etc.)
};

// Order-preserving catalog for terminals seen during grammar parsing.
class TerminalCatalog {
public:
    // Returns true if this spelling is first-seen (new record added).
    // forcedId >= 0 lets you fix an explicit ID (rare; typically leave -1).
    bool note(const std::string& spelling,
              const std::string& occur_ctx = {},
              int forcedId = -1);

    const std::vector<TerminalRecord>& list() const { return ordered_; }

private:
    std::unordered_map<std::string, size_t> index_; // spelling → ordered_ idx
    std::vector<TerminalRecord>             ordered_;
};

// Simple, stable canonicalization for a token "name" from spelling
// (you can swap this to call your centralized naming later).
std::string defaultCanonicalTokenName(const std::string& spelling);

} // namespace buchar::syntax

#endif // BUCHAR_SYNTAX_TERMINAL_CATALOG_HPP
