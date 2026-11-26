<!-- SPDX-FileCopyrightText: 2025-2026 Pavel Mokry -->
<!-- SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception -->

# BUCHAR Standard-Library Module Tree

This page records the subject-folder layout of `languages/buchar/stdlib/` and the
planned module set it is shaped to hold. It is the tree proposed and adopted by
`BUCHAR/7-4`.

Bare file names are today's modules relocated unchanged; annotated ones are
candidate future modules, each beside the author's unpublished Wolfram Language
package that sets its goal - what the module must express, never how it does it
(DG-IP-N). Nothing outside the
`physics/units/` and `math/` moves is part of BUCHAR/7-4's implementation.

```
languages/buchar/stdlib/
  math/
    linalg.bu                 # relocated
    sparse.bu                 # relocated
    quadrature.bu             # WettechTools/numinteg
    roots.bu                  # FDM/NonlinAlgebra, WettechTools/solve
    optimize.bu               # WettechTools/Minimizations
    interp.bu                 # WettechTools/Interpolations
    ode.bu                    # OSM
    special.bu                # GeometricalOptics/ZernikeTools
    stats.bu                  # WettechTools/NonparametricFitting
    signal.bu                 # WettechTools/DiscreteSignals
  physics/
    units/
      si_prefixes.bu          # relocated
      si_units.bu             # relocated
      cgs_units.bu            # relocated
      gaussian_cgs_units.bu   # relocated
      abs_fps_units.bu        # relocated
      grav_fps_units.bu       # relocated
      conv/
        abs_fps_grav_fps_conv.bu   # relocated
        abs_fps_si_conv.bu         # relocated
        cgs_abs_fps_conv.bu        # relocated
        cgs_grav_fps_conv.bu       # relocated
        cgs_si_conv.bu             # relocated
        gaussian_cgs_si_conv.bu    # relocated
        grav_fps_si_conv.bu        # relocated
    tensors.bu                # PhysicalProperties/TensorTools
    crystal.bu                # PhysicalProperties/Crystalography
    waves.bu                  # WettechTools/waves
    materials/
      ag.bu au.bu kdp.bu rdp.bu    # PhysicalProperties/Datasheets
  pde/
    fdm.bu                    # SHIPPED (BUCHAR/7-9, 7-10, 7-13, 7-11):
                              #   FDM/LinearParametric,
                              #   FDM/NonlinearParametric - 1D boundary
                              #   problems, derived stencils, damped Newton,
                              #   k coupled fields, per-point window choice,
                              #   internal interface conditions, evolution in
                              #   time, and the paired step/residual
                              #   convergence test; a summation-by-parts
                              #   layout with weak joins (7-27)
    fve.bu                    # SHIPPED (BUCHAR/7-28): 1D finite volume
                              #   elements for conservative diffusion of k
                              #   coupled fields - graded meshes, confined
                              #   fields, BDF1/BDF2 with step control, Newton
                              #   with a block-tridiagonal solve
    grid.bu                   # FDM/Grid
    scheme.bu                 # FDM/Schemes, BDF
  optics/
    rays.bu                   # GeometricalOptics/RayTracing
    wavefront.bu              # GeometricalOptics/Wavefront
    tomography.bu             # GeometricalOptics/Tomography
    imaging.bu                # GeometricalOptics/ImageTools
  chem/
    kinetics.bu               # ChemicalEngineering/ReactionKinetics
  data/
    heap.bu                   # WettechTools/BinaryHeap
  io/
    plot/
      canvas.bu               # SHIPPED (BUCHAR/7-16): the byte door a document
                              #   is written through, the device-space display
                              #   list both writers consume, and the Helvetica
                              #   text metric
      svg.bu                  # SHIPPED (BUCHAR/7-14, 7-16): SVG drawing
                              #   primitives over the display list
      pdf.bu                  # SHIPPED (BUCHAR/7-16): PDF drawing primitives
                              #   over the same list - uncompressed stream,
                              #   base-14 Helvetica, nothing embedded
      listplot.bu             # SHIPPED (BUCHAR/7-14, 7-16): Wolfram/ListPlot -
                              #   plot range, per-curve style, axis labels,
                              #   legend, epilog graphics in data coordinates,
                              #   linear and decade axes, SVG, PDF and HTML
                              #   output
      film.bu                 # SHIPPED (BUCHAR/7-15): a run of frames as one
                              #   self-contained page, with play, pause and a
                              #   scrub slider
      serve.bu                # SHIPPED (BUCHAR/7-17): a loopback HTTP server
                              #   answering a browser while the solve runs, so
                              #   an update replaces the drawing rather than
                              #   the page
    text/
      format.bu               # SHIPPED (BUCHAR/7-18): numbers in a fixed
                              #   shape - %.Nf and %.Ne spellings built from
                              #   integers - and text padded to a column, so
                              #   a console table lines up
    matlab.bu                 # WettechTools/ToMatlab
    comsol.bu                 # WettechTools/ComsolPostprocessing
    freefem.bu                # FreeFemLink
    zip.bu                    # WettechTools/zipio (needs a runtime fragment)
```

`io/plot/` is the tree's third place at depth three, after `physics/units/conv/`
and `physics/materials/`. It is one subject that needs several modules rather
than several subjects: the primitives exist to be shared between the plotter
and a caller's epilog, and a plot layer named for its folder would make every
import line read `io.plot.plot`, which DG-7-4-D's reason for naming folders by
subject argues against.

The folder holds FOUR modules and the shape is a T, not a chain. `canvas.bu` is
what the writers have in common and neither owns - the byte sink, the display
list, the text metric - so `svg.bu` and `pdf.bu` are peers that do not import
each other, and `listplot.bu` computes geometry once and hands the one list to
either. A backend put in `svg.bu` instead would have made the PDF writer depend
on the SVG writer for a byte buffer, and the module name would have stopped
describing its contents (DG-7-16-D).

Two properties of this shape are deliberate. Filenames are unchanged for every
relocated file, so no `module X;` declaration and no `import X;` in any test or
benchmark is touched by BUCHAR/7-4. And the depth stays at two levels except
for `physics/units/conv/` and `physics/materials/`, matching the two-level
convention of the author's Wolfram Language packages - a depth that becomes the
dotted path each module answers to under BUCHAR/3-12.

## Constraints on extending the library

These are carried-forward findings from the phases that wrote
`languages/buchar/stdlib/`, and they constrain any phase that writes more of it.
They lived in `docs/todo.md` under BUCHAR-7 until that domain's last open phase
closed, at which point a queue entry was the wrong place for a standing rule.

- Representation is builtin and algorithms are BUCHAR. Extend
  `stdlib/math/linalg.bu` and `stdlib/math/sparse.bu`; do not start parallel
  libraries or move algorithms into compiler/runtime helpers.
- Solvers take the scalar `solver_options` record and distinct checked method
  names; DG-5-D owns any future keyword-argument facility.
- The dense kernels - `dot`, `norm`, `axpy`, `hadamard`, `outer` - decline a
  sparse argument by name; sparse operands have their own named surface. Mixed
  operands are declined rather than densified or compressed.
- A signature states a rank and no extent (`vector[float]`,
  `sparsematrix[float]`, `dynarray[float, .., ..]`): compatibility is
  rank-only and the real length is `.dimensions(0)`.
- `a == 0 or b == 0` does not parse - `or`/`and` bind *tighter* than comparison,
  so parenthesise. A compound extent (`matrix[float, m + 1, n]`) does parse.
- A structural argument reaches a `derive` recipe as a compile-time **literal**
  or not at all: `@select` comparing a still-free symbol matches nothing and
  silently takes its default. A compile-time configuration is therefore a module
  of `expr` constants, never `let` globals.
- A function type cannot cross a module boundary, though a record can. A library
  module cannot take a callback and own a loop; it owns what is common and the
  caller passes data and drives.
- A *builtin* enum cannot cross that boundary either, though one the module
  declares can: an exported function returning `io_status` is refused, which is
  why `io.plot.canvas` declares `canvas_status` and `math.sparse` its
  `numerical_status` (BUCHAR/7-14).
- **A served page may not draw either, and for the same reason.** `io.plot.serve`
  sends the SVG `plot_display_list` produced and the page assigns it to an
  element; there is no scale, tick rule or path builder in its script.
  `check_buchar_serve.py` asserts the shell carries none of `createElement`,
  `setAttribute`, `appendChild` or `Math.`, and that the polyline it fetches
  carries exactly as many coordinate pairs as the program plotted
  (BUCHAR/7-17).
- **A wait on a peer is measured in SECONDS, never in polls.** A poll budget
  over a non-blocking socket is a wall-clock bound that shrinks as the machine
  gets faster, and a solve that busy-waits between polls holds the core the
  peer needs in order to send. Measured: about one request in three hundred was
  dropped unanswered under a four-thousand-poll budget, in single-digit
  milliseconds, purely because the client thread had not been scheduled yet
  (BUCHAR/7-17).
- **A film's page may not draw.** `DG-7-15-A` bought a film's size by hoisting
  the furniture out of every frame, not by moving geometry into the page, and
  `t1121` asserts that the page's script builds no element. A follow-up wanting
  interpolation between frames is reopening that gate, not extending it
  (BUCHAR/7-15).
- **A plot's display list is three layers, and all three must stay whole.**
  `plot_underlay`, `plot_layer` and `plot_overlay` concatenate to exactly
  `plot_display_list`, and `t1121` compares them entry for entry. Moving a
  primitive between layers - the legend into the underlay, where a curve would
  then cover it - leaves every other count intact (BUCHAR/7-15).
- **A resource crosses a module boundary, bare or in a record, but may not be a
  module GLOBAL.** `file`, `listener`, `connection` and the readers and writers
  are one kind. A parameter, a return, and a record field carrying one all work
  since BUCHAR/5-31, which is what lets `io.plot.serve` hand back a `server`
  holding a listener. A bare `var shared: file;` at module level is still
  refused with a located "cross-module storage is not supported"; the
  CALLER owns the handle and the module owns the logic.
- **Writing through a `ref[T]` binding is now an ordinary assignment, and used
  not to be.** Until BUCHAR/5-33 a write-through emitted a bare store, so it
  took none of the ownership an assignment applies: the overwritten value was
  never released and the new one was freed under the caller at the statement
  boundary. `t = t + "ab";` through a `ref string` handed the caller a string
  whose LENGTH was right and whose BYTES were someone else's, about one call in
  four, silently - which is why `io.plot.serve` returned a record from its
  request reader rather than filling a `ref string` out-parameter. The rule is
  lifted and the reader is back in its plain form (BUCHAR/7-17B): a `ref string`
  out-parameter is an ordinary spelling, and `canvas_colour_rgb`'s `ref float`
  triple is the house shape it now matches. The
  same store was every referent kind's, not only `string`, so a `ref complex`
  kept its old imaginary part, a `ref string[15]` took an ARC pointer into
  inline bytes, a `ref` record leaked its old ARC leaves, and a whole-array
  assignment through a `ref array[T, n]` segfaulted (BUCHAR/5-33).
- **An import is not transitive, and that reaches enumerators.** A caller handed
  an enum from a module it did not import holds a value whose cases it cannot
  name. A module passing one outward therefore owes its caller a predicate over
  it - `plot_ok` is that, over `canvas_status` - or the caller must import
  the declaring module too (BUCHAR/7-14).
- **No escape is decoded in a string literal.** `"\""` reaches a file as a
  backslash followed by a quote. A module emitting a quoted format builds its
  quote with `chr(34)` and its newline with `chr(10)`, and quotes in ONE
  function rather than at every site (BUCHAR/7-14).
- `str` on a float gives six significant digits, not the seventeen `savetxt`
  writes, and takes no digit count. A module wanting a fixed number of decimals
  rounds before formatting.
- **That form is `%g`, so it is EXPONENTIAL at or above `1e6` and below
  `1e-4`**: `str(1000000.)` is `1e+06`. A format that does not accept exponent
  notation - a PDF content stream is one - must not be fed `str` on a float at
  all. `canvas_num` formats from `str` on INTEGERS, which is exact, and is the
  spelling to reuse (BUCHAR/7-16).
- `at` and `e` are reserved - the loop-index keyword and Euler's number - and
  both are plausible names for an ordinary local.
- An `expr` formal reserves its name for the rest of its file (BUCHAR/3-14), so
  a module's placeholder names are taken from its callers. A recipe whose
  arguments are *listings* escapes this: `@d[wrt = V]` computes the variable
  instead of naming it, so a multi-slot surface needs no placeholder convention
  at all.
- A settings file decides its own vector's length: `loadtxt` into a
  `vector[float, 7]` from a six-row file returns `io_success` and leaves six
  elements, so reading row 6 traps. A phase adding a settings row guards it and
  updates every tracked config (BUCHAR/7-11).
- `tolerance` in the `math.sparse` solvers is a *relative* residual, so a value
  below `norm(A) * eps` can never be reached and reports `ns_iteration_limit`
  forever; a `1/h^2` discretisation raises that floor as the grid refines. And
  unpreconditioned BiCGStab breaks down outright on a system mixing symmetric
  rows with one-sided ones - name `fm_gmres` with a full restart, or `fm_lsqr`.
- **A tracked result may print only what the computation resolves.** Since
  `BUCLE/RUNTIME-15-LIBM` a program's elementary functions are its own - LLVM
  libc compiled into the program rather than the machine's `ucrtbase` - so one
  executable prints the same digits on every machine (DG-7-23-A). A digit below
  the solver tolerance, or a value that is rounding noise, still moves with
  anything that changes the arithmetic itself: a compiler release, an
  optimization level, a reordered sum. `fdm_step_system` solves a
  decoupled row - a Dirichlet row, an absent field - exactly, so an endpoint
  prints its value rather than noise (BUCHAR/7-22, DG-7-22-A).
- A `math.sparse` solver can return `ns_success` with an answer that is not a
  number, and nothing in that module checks. `fdm_step_system` refuses a
  non-finite step since BUCHAR/7-12; every other caller still believes one.
  Whether the thirteen `linsolve_*` functions should validate what they hand
  back is open and belongs to whoever next touches them.
- A record's field defaults are applied by its CONSTRUCTOR. `var s: rec;` zeroes
  the storage, `rec()` defaults it, and for a policy record the difference is
  silent: a zeroed factor or threshold makes the mechanism run and do nothing.
  A library record whose zero state is not its intended state says so in its own
  comment (BUCHAR/7-12).
- A run-time weight does not switch a term off. `w*exp(b*du)` with `w = 0` still
  evaluates the exponential, which overflows to infinity, and `0 * inf` is NaN.
  A structural alternative is `@select` on a compile-time `expr` constant, which
  resolves to one arm and emits only that one.
- A checkerboard STEP is not a stalled ITERATION. Measured in BUCHAR/7-12:
  `report.oscillation` reaches exactly 1 on a model nonlinear in `u'` and Newton
  converges through it to `1.e-10` in eleven steps. The corpus does not yet hold
  a problem the globalization strategies rescue, so a phase claiming one must
  build it and measure it rather than assume the mode is the failure.
- `io/plot/`: `str` is `%g`, which a PDF stream rejects at `1e6`, so
  `canvas_num` and `io.text.format` format from integers. A tick label carries
  at most six decimals, so an axis spanning `1e-12` reads `0` at every tick.
- `io/plot/`: a display-list kind is four sites - `canvas` declares it,
  `listplot` produces it, and BOTH writers must render it or it is silently
  absent from one format. `t1119` counts the list against both documents.
- `io/plot/`: text is measured for PDF and anchored for SVG, so the two formats
  agree only as closely as a machine's sans-serif matches Helvetica.
