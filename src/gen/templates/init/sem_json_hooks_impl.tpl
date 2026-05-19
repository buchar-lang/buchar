#include <bucle/langs/{{LANG}}/sem/json_hooks.hpp>

#include <bucle/compiler/sem/hook_registry.hpp>
#include <bucle/compiler/sem/ops/sem_ops.hpp>

namespace bucle::langs::{{LANG}}::sem {

// Implement language-specific semantic hooks here.
// Add a declaration to json_hooks.hpp for each hook function and register it
// in the static registrar below so the dynamic sem interpreter can call it.

namespace {
struct {{LANG_CLASS}}SemHookRegistrar {
  {{LANG_CLASS}}SemHookRegistrar() {
    // ::bucle::sem::registerSemStateHook("{{LANG}}", "hook_name", &hook_fn);
  }
} g_{{LANG}}_sem_hook_registrar;
} // namespace

} // namespace bucle::langs::{{LANG}}::sem
