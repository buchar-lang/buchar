// =============================================
// File: tests\pascalli\cases\compile\uses_const_expr\constdefs.pas
// =============================================
// This file is part of the Buchar and Bucle Project.
// SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
// SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
// PASCALLI's Academic Study Chassis for an Applied Learning-oriented Language Implementation

unit constdefs;

interface
  const
    base = 7;
    next = base + 1;
    negative = -next;
    product = (base - 1) * 3;
    realBase = 1.5;
    realProduct = (realBase + 0.5) * 3;
    textValue = 'folded';
    copiedText = textValue;

implementation

end.
