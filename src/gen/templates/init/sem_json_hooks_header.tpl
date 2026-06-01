#include <bucle/compiler/sem/ops/sem_op_state.hpp>

namespace bucle::langs::{{LANG}}::sem {

void register{{LANG_CLASS}}SemExtensions();

// Declare language-specific semantic hook functions here.
// Each hook called from generated passes.cpp via the hook_call opcode must
// be listed.  Implement hooks in json_hooks.cpp and register each one with
// registerSemStateHook in register{{LANG_CLASS}}SemExtensions().

} // namespace bucle::langs::{{LANG}}::sem
