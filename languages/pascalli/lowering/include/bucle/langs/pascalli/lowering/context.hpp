// =============================================
// File: languages\pascalli\lowering\include\bucle\langs\pascalli\lowering\context.hpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

#ifndef BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP
#define BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP

#include <bucle/compiler/dyn-lower/context.hpp>

namespace bucle::langs::pascalli::lowering {

// Pascalli-specific runtime shim handles.  Cached on first use by the
// hardcoded BirLowererVisitor path; the dynamic path re-creates them via
// free-function helpers in lower_hooks.cpp and does not use this struct.
struct Hooks {
  ::bucle::bir::Function* ensure_write_i64 (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_write_f64 (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_write_bool(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_write_cstr(::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_newline   (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_read_i64  (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_read_f64  (::bucle::bir::Builder& B);
  ::bucle::bir::Function* ensure_read_cstr (::bucle::bir::Builder& B);
};

// Pascalli lowering context: extends the BUCLE shared LoweringContext with
// Pascalli-specific runtime shim handles (used only by BirLowererVisitor).
struct Context : public ::bucle::lower::LoweringContext {
  Hooks hooks;

  explicit Context(::bucle::bir::Module& m,
                   const ::bucle::sem::Context* sem = nullptr)
      : LoweringContext(m, sem) {}
};

} // namespace bucle::langs::pascalli::lowering

#endif // BUCLE_LANGUAGES_PASCALLI_CONTEXT_HPP
