#include <memory>

namespace bucle::cli {
class Subcommand;
std::unique_ptr<Subcommand> make_run_command();
} // namespace bucle::cli
