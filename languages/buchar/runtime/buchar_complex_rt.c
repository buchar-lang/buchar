/* =============================================
 * File: languages\buchar\runtime\buchar_complex_rt.c
 * =============================================
 * This file is part of the Buchar and Bucle Project (c) 1995-2026 North Bohemian Computing Factory
 * BUCHAR's Universal Computational Hammer for Analysis and Research
 *
 * BUCLE/RUNTIME-5 - the BUCHAR complex runtime, as a runtime fragment.
 *
 * One fragment, one ABI cluster (DG-RT-B). `buchar_complex_pow_int` calls
 * `buchar_complex_div` for a negative exponent and nothing outside the pair
 * calls either, so this is a closure of its own and a program with no complex
 * arithmetic links none of it. `buchar_print_complex_noeol` is merged in for
 * the reason DG-RT-B allows: it is reached only together with them.
 *
 * This pair is the campaign's own worked example of the defect it exists to
 * remove. materializeBucharRuntime had to say, in prose:
 *
 *     Power first, division second: the power helper's negative-exponent arm
 *     *declares* buchar_complex_div, and a declaration is what the div definer
 *     looks for. The reverse order leaves an undefined symbol in any program
 *     that writes `z ^ -n` without ever writing a complex `/`.
 *
 * A translation unit has no such rule. The ordering constraint is not solved
 * here, it is absent.
 *
 * The result of both arithmetic helpers travels through an out pointer rather
 * than as a returned pair, and that stays. By-value aggregate returns are the
 * fragile part of any C ABI, BUCHAR/1-3B made no promise about how the
 * `{ f64, f64 }` pair is passed, and the caller allocates the destination it
 * was going to need anyway because BIR has no `insertvalue` and assembles every
 * aggregate through memory. The description spells the parameter `ptr`, so the
 * generated header says `void*`; a typed pointer spelling touches the schema,
 * the generator and the audit, and docs/todo.md defers it to RUNTIME-7.
 */

#include "bucle_rt_platform.h"
#include "buchar_rt_abi.h"

/* `%g` is the same numeric formatting `float` uses; the sign on the imaginary
 * part is what produces `a-bi` rather than `a+-bi`. */
void buchar_print_complex_noeol(double re, double im) {
  bucle_rt_print_f64_g(re);
  bucle_rt_print_f64_g_signed(im);
  bucle_rt_print_cstr("i");
}

/* Complex division by Smith's algorithm rather than the textbook formula.
 *
 * The naive form divides by `br*br + bi*bi`, which overflows to infinity
 * whenever either component exceeds about 1e154 and flushes to zero below about
 * 1e-162 - so `complex(1e200, 0.) / complex(1e200, 0.)` yields `nan` instead of
 * `1`, for operands nowhere near the edge of the format. Smith's form factors
 * out the larger component first, so the intermediate stays within range for
 * any operand pair the format can hold.
 *
 *   |br| >= |bi|:  r = bi/br, d = br + bi*r, out = ((ar + ai*r)/d, (ai - ar*r)/d)
 *   otherwise:     r = br/bi, d = br*r + bi, out = ((ar*r + ai)/d, (ai*r - ar)/d)
 */
void buchar_complex_div(double ar, double ai, double br, double bi, void* out) {
  double* result = (double*)out;
  if (bucle_rt_abs_f64(br) >= bucle_rt_abs_f64(bi)) {
    const double r = bi / br;
    const double d = br + bi * r;
    result[0] = (ar + ai * r) / d;
    result[1] = (ai - ar * r) / d;
    return;
  }
  const double r = br / bi;
  const double d = br * r + bi;
  result[0] = (ar * r + ai) / d;
  result[1] = (ai * r - ar) / d;
}

/* `z ^ n` for every integer n, by exponentiation by squaring: O(log |n|)
 * complex multiplications, and exact for the small exponents that dominate real
 * code - `z ^ 2` is one multiply, where `exp(n * ln(z))` would round twice
 * through transcendentals and hand back 3.0000000000000004.
 *
 * The INT64_MIN case needs no special arm, which is worth stating because it
 * looks like it should. The magnitude is `0 - n` read as unsigned, which for
 * INT64_MIN is exactly 2^63 - the magnitude wanted. Every subsequent use of the
 * counter is unsigned, halving it and comparing it against zero, so the value
 * is never interpreted as negative and the arithmetic is correct rather than
 * accidentally correct. Spelling the counter `int64_t` and negating it would
 * have been undefined behaviour at exactly this input.
 *
 * A negative exponent takes the reciprocal at the end rather than inverting the
 * base first: one division on the finished accumulator instead of one before a
 * loop that would then square the rounding error. */
void buchar_complex_pow_int(double zr, double zi, int64_t n, void* out) {
  const int negative = n < 0;
  uint64_t remaining = negative ? (0u - (uint64_t)n) : (uint64_t)n;

  double rr = 1.0, ri = 0.0;   /* accumulator */
  double br = zr, bi = zi;     /* running square */

  while (remaining != 0) {
    if (remaining & 1u) {
      const double next_rr = rr * br - ri * bi;
      const double next_ri = rr * bi + ri * br;
      rr = next_rr;
      ri = next_ri;
    }
    const double next_br = br * br - bi * bi;
    const double next_bi = 2.0 * (br * bi);
    br = next_br;
    bi = next_bi;
    remaining >>= 1;
  }

  if (negative) {
    buchar_complex_div(1.0, 0.0, rr, ri, out);
    return;
  }
  double* result = (double*)out;
  result[0] = rr;
  result[1] = ri;
}
