#include <bucle/compiler/dyn-lower/context.hpp>

namespace bucle::langs::{{LANG}}::lowering {

// {{LOWER_CONTEXT_COMMENT}}
struct Hooks {
};

// Language lowering context: extends the BUCLE shared LoweringContext.
// Add language-specific runtime shim handles to Hooks above and cache them here.
struct Context : public ::bucle::lower::LoweringContext {
  Hooks hooks;

  explicit Context(::bucle::bir::Module& m,
                   const ::bucle::sem::Context* sem = nullptr)
      : LoweringContext(m, sem) {}
};

} // namespace bucle::langs::{{LANG}}::lowering
