#include <bucle/langs/{{LANG}}/sem/json_hooks.hpp>

#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>

namespace bucle::langs::{{LANG}}::sem {

// Implement language-specific semantic hooks here.
// Add a declaration to json_hooks.hpp for each hook function and register it
// in register{{LANG_CLASS}}SemExtensions() so the dynamic sem interpreter can
// call it.

void register{{LANG_CLASS}}SemExtensions() {
    // ::bucle::sem::registerSemStateHook("{{LANG}}", "hook_name", &hook_fn);
}

} // namespace bucle::langs::{{LANG}}::sem
