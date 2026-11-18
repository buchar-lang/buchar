/* =============================================
 * File: languages\buchar\runtime\buchar_variant_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project.
 * SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
 * SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * Derivation: original. Written for this runtime; no other implementation was
 * a source.
 *
 * BUCHAR/1-16 - algorithms over the closed inline variant ABI.
 */

#include "bucle_rt_platform.h"
#include "bucle_rt_arc.h"
#include "buchar_rt_abi.h"

typedef struct BucharVariant {
  int64_t tag;
  uint64_t payload[2];
} BucharVariant;

enum {
  BUCHAR_VARIANT_INT = 0,
  BUCHAR_VARIANT_FLOAT = 1,
  BUCHAR_VARIANT_COMPLEX = 2,
  BUCHAR_VARIANT_STRING = 3
};

static BucharString* variant_string(const BucharVariant* value) {
  return (BucharString*)(uintptr_t)value->payload[0];
}

static double variant_double(const BucharVariant* value, size_t index) {
  double result = 0.0;
  bucle_rt_copy(&result, &value->payload[index], sizeof(result));
  return result;
}

static const char* variant_type_name(int64_t tag) {
  switch (tag) {
    case BUCHAR_VARIANT_INT: return "int";
    case BUCHAR_VARIANT_FLOAT: return "float";
    case BUCHAR_VARIANT_COMPLEX: return "complex";
    case BUCHAR_VARIANT_STRING: return "string";
    default: return "<invalid>";
  }
}

void buchar_variant_copyin(void* slot) {
  BucharVariant* value = (BucharVariant*)slot;
  if (value->tag == BUCHAR_VARIANT_STRING)
    (void)bucle_arc_retain(variant_string(value));
}

void buchar_variant_retain(void* slot) {
  buchar_variant_copyin(slot);
}

void buchar_variant_destroy(void* slot) {
  BucharVariant* value = (BucharVariant*)slot;
  if (value->tag == BUCHAR_VARIANT_STRING)
    bucle_arc_release(variant_string(value));
}

int64_t buchar_variant_eq(void* lhs_slot, void* rhs_slot) {
  const BucharVariant* lhs = (const BucharVariant*)lhs_slot;
  const BucharVariant* rhs = (const BucharVariant*)rhs_slot;
  if (lhs->tag != rhs->tag) return 0;
  switch (lhs->tag) {
    case BUCHAR_VARIANT_INT:
      return lhs->payload[0] == rhs->payload[0];
    case BUCHAR_VARIANT_FLOAT:
      return variant_double(lhs, 0) == variant_double(rhs, 0);
    case BUCHAR_VARIANT_COMPLEX:
      return variant_double(lhs, 0) == variant_double(rhs, 0)
          && variant_double(lhs, 1) == variant_double(rhs, 1);
    case BUCHAR_VARIANT_STRING:
      return buchar_string_eq(variant_string(lhs), variant_string(rhs));
    default:
      return 0;
  }
}

BucharString* buchar_variant_typename(void* slot) {
  const BucharVariant* value = (const BucharVariant*)slot;
  const char* name = variant_type_name(value->tag);
  int64_t length = 0;
  while (name[length] != 0) ++length;
  return buchar_string_from_literal(name, length);
}

void buchar_variant_print_noeol(void* slot) {
  const BucharVariant* value = (const BucharVariant*)slot;
  switch (value->tag) {
    case BUCHAR_VARIANT_INT:
      buchar_print_i64_noeol((int64_t)value->payload[0]);
      return;
    case BUCHAR_VARIANT_FLOAT:
      buchar_print_f64_noeol(variant_double(value, 0));
      return;
    case BUCHAR_VARIANT_COMPLEX:
      buchar_print_complex_noeol(
          variant_double(value, 0), variant_double(value, 1));
      return;
    case BUCHAR_VARIANT_STRING:
      buchar_print_string_noeol(variant_string(value));
      return;
    default:
      buchar_variant_type_error(value->tag, -1);
  }
}

void buchar_variant_type_error(int64_t actual_tag, int64_t expected_tag) {
  bucle_rt_print_cstr("runtime error: variant holds '");
  bucle_rt_print_cstr(variant_type_name(actual_tag));
  bucle_rt_print_cstr("', expected '");
  bucle_rt_print_cstr(variant_type_name(expected_tag));
  bucle_rt_print_cstr("'\n");
  bucle_rt_exit(1);
}
