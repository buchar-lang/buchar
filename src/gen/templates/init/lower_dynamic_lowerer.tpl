#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>

using namespace bucle::lower;

namespace bucle::langs::{{LANG}}::lowering {
namespace {

bool {{LANG}}_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                             const ::bucle::sem::Context& sem,
                             ::bucle::bir::Module& out,
                             const LoweringPackage& package,
                             std::string& err) {
  LoweringContext C(out, &sem);
  LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

struct {{LANG_CLASS}}LoweringRegistrar {
  {{LANG_CLASS}}LoweringRegistrar() {
    registerDynamicLowerer("{{LANG}}", &{{LANG}}_dynamic_lower);
  }
} g_registrar;

} // namespace
} // namespace bucle::langs::{{LANG}}::lowering
