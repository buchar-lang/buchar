// =============================================
// File: languages\bubas\runtime\bubas_runtime.cpp
// =============================================
// This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
// BUBAS's Ultrasimple BUCLE Applied Syntax

#include <cmath>
#include <cstdio>

// BUBAS runtime functions — extern "C" so LLVM-emitted calls resolve at link time.
extern "C" {

void bubas_print_number(double v) {
  // Use %g to suppress trailing zeros (BASIC numeric display style).
  std::printf("%g", v);
}

void bubas_print_string(const char* s) {
  if (s) std::printf("%s", s);
}

void bubas_print_newline() {
  std::putchar('\n');
}

// Advance to the next 14-column tab zone (ZX Spectrum BASIC comma behaviour).
// We track column position via a static counter; reset on newline.
void bubas_print_tab() {
  static int col = 0;
  const int zone = 14;
  int spaces = zone - (col % zone);
  if (spaces == 0) spaces = zone;
  for (int i = 0; i < spaces; ++i) std::putchar(' ');
  col += spaces;
}

double bubas_pow(double base, double exp) {
  return std::pow(base, exp);
}

} // extern "C"
