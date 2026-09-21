// =============================================
// File: languages\buchar\sem\include\bucle\langs\buchar\sem\module_path.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research
//
// BUCHAR/3-12 - the one definition of a module's spelling.
//
// `import physics.units.si_units;` and `module physics.units.si_units;` carry
// their path as a `PATH` chain of `SequenceItemASTNode`s over
// `IdentifierASTNode`s, and there is no string field beside it (DG-3-12-A). A
// consumer that wants the module's name joins the chain here, so every consumer
// - module resolution, the import hooks, the Symbolic VM's alias scope, and
// lowering's link names - agrees on one text for one module.
//
// Header-only because it is one walk over a chain and both semantics and
// lowering compile it.

#ifndef LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_MODULE_PATH_HPP
#define LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_MODULE_PATH_HPP

#include <bucle/compiler/frontend/ast/ast_kernel.hpp>

#include <string>

namespace bucle::langs::buchar::sem {

// The dotted spelling of an `import` or `module` declaration's path:
// `physics.units.si_units`. Empty when the node carries no path, which only a
// malformed tree can produce; callers treat an empty name as unresolvable.
inline std::string module_path_text(const ::bucle::ast::BaseASTNode& declaration) {
  std::string text;
  const ::bucle::ast::BaseASTNode* item = nullptr;
  declaration.getField("PATH", item);
  while (item) {
    const ::bucle::ast::BaseASTNode* segment = nullptr;
    item->getField("ITEM", segment);
    std::string name;
    if (segment) segment->getFieldStr("name", name);
    if (!text.empty()) text += '.';
    text += name;
    const ::bucle::ast::BaseASTNode* next = nullptr;
    item->getField("NEXT", next);
    item = next;
  }
  return text;
}

} // namespace bucle::langs::buchar::sem

#endif // LANGUAGES_BUCHAR_SEM_INCLUDE_BUCLE_LANGS_BUCHAR_SEM_MODULE_PATH_HPP
