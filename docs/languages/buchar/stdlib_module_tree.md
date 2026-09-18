# BUCHAR Standard-Library Module Tree

This page records the subject-folder layout of `languages/buchar/stdlib/` and the
planned module set it is shaped to hold. It is the tree proposed and adopted by
`BUCHAR/7-4`.

Bare file names are today's modules relocated unchanged; annotated ones are
candidate future modules with their Wolfram origin. Nothing outside the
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
                              #   convergence test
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
    matlab.bu                 # WettechTools/ToMatlab
    comsol.bu                 # WettechTools/ComsolPostprocessing
    freefem.bu                # FreeFemLink
    zip.bu                    # WettechTools/zipio (needs a runtime fragment)
```

Two properties of this shape are deliberate. Filenames are unchanged for every
relocated file, so no `module X;` declaration and no `import X;` in any test or
benchmark is touched by BUCHAR/7-4. And the depth stays at two levels except
for `physics/units/conv/` and `physics/materials/`, which mirrors the Wolfram
two-level convention the sources already use - and which becomes the dotted
path each module answers to under BUCHAR/3-12.
