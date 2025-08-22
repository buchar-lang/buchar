#ifndef BUCHAR_SYNTAX_TERMINAL_CATALOG_HPP
#define BUCHAR_SYNTAX_TERMINAL_CATALOG_HPP

#include <string>
#include <vector>
#include <unordered_map>

namespace buchar::syntax {

// One canonical record per unique spelling (first-seen wins).
struct TerminalRecord {
    std::string spelling;              // e.g. "begin", "+", ":="
    std::string canonicalName;         // token name used in LexerSpec (prefix_ + base)
    int         id = -1;               // if <0 → auto-assign in builder
    std::vector<std::string> occur_contexts; // where seen (rule names, etc.)
};

// Order-preserving catalog for terminals seen during grammar parsing.
class TerminalCatalog {
public:
    // Construct with a desired token-name prefix (e.g., "TK_", "TOK_", "tok_"; default "tok_").
    explicit TerminalCatalog(std::string tokenNamePrefix = "tok_");

    // Change / inspect the token-name prefix (affects future `note()` calls).
    void setTokenNamePrefix(std::string p) noexcept { prefix_ = std::move(p); }
    const std::string& tokenNamePrefix() const noexcept { return prefix_; }

    // Returns true if this spelling is first-seen (new record added).
    // forcedId >= 0 lets you fix an explicit ID (rare; typically leave -1).
    bool note(const std::string& spelling,
              const std::string& occur_ctx = {},
              int forcedId = -1);

    const std::vector<TerminalRecord>& list() const { return ordered_; }

private:
    // Produces the *base* canonical name from spelling (UPPER words joined by '_', no prefix).
    static std::string canonicalBaseFromSpelling(const std::string& spelling);

    std::string prefix_; // applied in `note()`: canonicalName = prefix_ + canonicalBaseFromSpelling(spelling)
    std::unordered_map<std::string, size_t> index_; // spelling → ordered_ idx
    std::vector<TerminalRecord>             ordered_;
};

} // namespace buchar::syntax

#endif // BUCHAR_SYNTAX_TERMINAL_CATALOG_HPP
