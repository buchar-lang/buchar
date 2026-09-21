// =============================================
// File: languages\buchar\lowering\src\context.cpp
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// BUCHAR's Universal Computational Hammer for Analysis and Research

#include <bucle/langs/buchar/lowering/context.hpp>

namespace bucle::langs::buchar::lowering {

::bucle::bir::Type* buchar_bir_type(Context& C, const std::string& typeName) {
    if (typeName == "bool")              return C.B.typeI1();
    if (typeName == "int"   ||
        typeName == "int64" ||
        typeName == "uint64")            return C.B.typeI64();
    if (typeName == "int8"  || typeName == "uint8")  return C.B.typeI8();
    if (typeName == "int32" || typeName == "uint32") return C.B.typeI32();
    if (typeName == "float")             return C.B.typeF64();
    return C.B.typeF64(); // fallback
}

} // namespace bucle::langs::buchar::lowering
