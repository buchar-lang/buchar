#include <bucle/compiler/dyn-lower/interpreter.hpp>
#include <bucle/compiler/dyn-lower/context.hpp>
#include <bucle/compiler/dyn-lower/execution.hpp>
#include <bucle/compiler/dyn-lower/package.hpp>
#include <bucle/compiler/sem/context.hpp>
#include <bucle/compiler/bir/module.hpp>

namespace bucle::langs::{{LANG}}::lowering {

bool {{LANG}}_dynamic_lower(const ::bucle::ast::BaseASTNode& root,
                             const ::bucle::sem::Context& sem,
                             ::bucle::bir::Module& out,
                             const ::bucle::lower::LoweringPackage& package,
                             std::string& err) {
  ::bucle::lower::LoweringContext C(out, &sem);
  C.sourcePath = package.sourcePath;
  ::bucle::lower::LoweringInterpreter interp(C, package);
  return interp.lower(root, err);
}

} // namespace bucle::langs::{{LANG}}::lowering
