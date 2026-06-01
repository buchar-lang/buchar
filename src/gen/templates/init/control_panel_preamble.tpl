#include <bucle/compiler/frontend/lang/language_init.hpp>
#include <bucle/compiler/lowering/ast_to_bir.hpp>
#include <bucle/langs/{{LANG}}/interface/lowering_entrypoint.hpp>
#include <bucle/langs/{{LANG}}/lowering/lowering_registry.generated.hpp>
#include <bucle/langs/{{LANG}}/sem/semantic_registry.generated.hpp>
#include <bucle/langs/{{LANG}}/sem/passes.hpp>
#include <bucle/compiler/sem/passes/pass_plan.hpp>
#include <bucle/compiler/sem/passes/basic_ast_passes.hpp>

namespace {

static void register_{{LANG}}_language() {
    bucle::passes::register_basic_ast_passes();
    ::bucle::langs::{{LANG}}::sem::register_{{LANG}}_semantic_extensions();
    ::bucle::langs::{{LANG}}::sem::register_{{LANG}}_semantic_passes();
    ::bucle::langs::{{LANG}}::lowering::register{{LANG_PASCAL}}LoweringExtensions();

    bucle::lowering::registerAstToBirLowerer(
      "{{LANG}}",
      &::bucle::langs::{{LANG}}::lowering::lower_ast_to_bir_entrypoint);
