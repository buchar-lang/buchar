# SPDX-FileCopyrightText: 2025-2026 Pavel Mokry
# SPDX-License-Identifier: Apache-2.0 WITH LLVM-exception

"""The shipped documentation set, as data (BUCLE/HELP-1 H1a, DG-HELP-1-J).

DG-INSTALL-1-H fixes which documentation a release carries. That decision lived
only as a prose table in `docs/references/phases/buchar-install.md`, and four
things need to read it: the link-closure check, the construct scanner, the HTML
renderer, and BUCHAR/INSTALL-2 S2's `docs` install rules. Four consumers
reading a prose table means four hand-maintained copies, and their disagreement
is silent - a page added to the table and not to an install rule ships as a
broken link rather than as an error.

J1 resolved that to this module. The three Python consumers import it; S2
invokes `--list` rather than keeping a fifth copy.

**This module is not the authority on what ships - DG-INSTALL-1-H is.** It is
the machine-readable statement of that gate's decision, and `REASON` records
why each entry is in the set so that a future edit has to disagree with a
stated reason rather than with a bare path. Changing the set means changing the
gate first.

Run:

    python tests/docs/shipped_docs.py --list           # rendered pages
    python tests/docs/shipped_docs.py --list --what all
"""

from pathlib import Path
import argparse
import sys


ROOT = Path(__file__).resolve().parents[2]


# --- The rendered documentation set -----------------------------------------
#
# Every page here is Markdown in the repository and HTML in the image
# (DG-HELP-1-G1: the image carries the rendered form only). Order is the order
# a reader meets them, which is also the order the generated index uses.

RENDERED_PAGES = (
    "docs/languages/buchar/user/getting_started.md",
    "docs/languages/buchar/user/coming_from_python_matlab_fortran.md",
    "docs/languages/buchar/user/symbolic_workflows.md",
    "docs/languages/buchar/user/performance.md",
    "docs/languages/buchar/user/diagnostics_and_pitfalls.md",
    "docs/languages/buchar/errors/B0001.md",
    "docs/languages/buchar/errors/B0002.md",
    "docs/languages/buchar/errors/B0003.md",
    "docs/languages/buchar/errors/B0004.md",
    "docs/languages/buchar/errors/B0005.md",
    "docs/languages/buchar/errors/B0006.md",
    "docs/languages/buchar/errors/B0007.md",
    "docs/languages/buchar/errors/B0008.md",
    "docs/languages/buchar/errors/B0009.md",
    "docs/languages/buchar/errors/B0010.md",
    "docs/languages/buchar/errors/B0011.md",
    "docs/languages/buchar/errors/B0012.md",
    "docs/languages/buchar/errors/B0013.md",
    "docs/languages/buchar/errors/B0014.md",
    "docs/languages/buchar/errors/B0015.md",
    "docs/languages/buchar/errors/B0016.md",
    "docs/languages/buchar/errors/B0017.md",
    "docs/languages/buchar/errors/B0018.md",
    "docs/languages/buchar/errors/B0019.md",
    "docs/languages/buchar/errors/B0020.md",
    "docs/languages/buchar/errors/B0021.md",
    "docs/languages/buchar/errors/B0022.md",
    "docs/languages/buchar/errors/B0023.md",
    "docs/languages/buchar/errors/B0024.md",
    "docs/languages/buchar/errors/B0025.md",
    "docs/languages/buchar/errors/B0026.md",
    "docs/languages/buchar/errors/B0027.md",
    "docs/languages/buchar/errors/B0028.md",
    "docs/languages/buchar/errors/B0029.md",
    "docs/languages/buchar/errors/B0030.md",
    "docs/languages/buchar/errors/B0031.md",
    "docs/languages/buchar/errors/B0032.md",
    "docs/languages/buchar/errors/B0033.md",
    "docs/languages/buchar/errors/B0034.md",
    "docs/languages/buchar/errors/B0035.md",
    "docs/languages/buchar/errors/B0036.md",
    "docs/languages/buchar/errors/B0037.md",
    "docs/languages/buchar/errors/B0038.md",
    "docs/languages/buchar/errors/B0039.md",
    "docs/languages/buchar/errors/B0040.md",
    "docs/languages/buchar/errors/B0041.md",
    "docs/languages/buchar/errors/B0042.md",
    "docs/languages/buchar/errors/B0043.md",
    "docs/languages/buchar/errors/B0044.md",
    "docs/languages/buchar/errors/B0045.md",
    "docs/languages/buchar/errors/B0046.md",
    "docs/languages/buchar/errors/B0047.md",
    "docs/languages/buchar/errors/B0048.md",
    "docs/languages/buchar/errors/B0049.md",
    "docs/languages/buchar/errors/B0050.md",
    "docs/languages/buchar/errors/B0051.md",
    "docs/languages/buchar/errors/B0052.md",
    "docs/languages/buchar/errors/B0053.md",
    "docs/languages/buchar/errors/B0054.md",
    "docs/languages/buchar/errors/B0055.md",
    "docs/languages/buchar/errors/B0056.md",
    "docs/languages/buchar/errors/B0057.md",
    "docs/languages/buchar/errors/B0058.md",
    "docs/languages/buchar/errors/B0059.md",
    "docs/languages/buchar/errors/B0060.md",
    "docs/languages/buchar/errors/B0061.md",
    "docs/languages/buchar/errors/B0062.md",
    "docs/languages/buchar/errors/B0063.md",
    "docs/languages/buchar/errors/B0064.md",
    "docs/languages/buchar/errors/B0065.md",
    "docs/languages/buchar/errors/B0066.md",
    "docs/languages/buchar/errors/B0067.md",
    "docs/languages/buchar/errors/B0068.md",
    "docs/languages/buchar/errors/B0069.md",
    "docs/languages/buchar/errors/B0070.md",
    "docs/languages/buchar/errors/B0071.md",
    "docs/languages/buchar/errors/B0072.md",
    "docs/languages/buchar/errors/B0073.md",
    "docs/languages/buchar/errors/B0074.md",
    "docs/languages/buchar/errors/B0075.md",
    "docs/languages/buchar/errors/B0076.md",
    "docs/languages/buchar/errors/B0077.md",
    "docs/languages/buchar/errors/B0078.md",
    "docs/languages/buchar/errors/B0079.md",
    "docs/languages/buchar/errors/B0080.md",
    "docs/languages/buchar/errors/B0081.md",
    "docs/languages/buchar/errors/B0082.md",
    "docs/languages/buchar/errors/B0083.md",
    "docs/languages/buchar/errors/B0084.md",
    "docs/languages/buchar/errors/B0085.md",
    "docs/languages/buchar/errors/B0086.md",
    "docs/languages/buchar/errors/B0087.md",
    "docs/languages/buchar/errors/B0088.md",
    "docs/languages/buchar/errors/B0089.md",
    "docs/languages/buchar/errors/B0090.md",
    "docs/languages/buchar/errors/B0091.md",
    "docs/languages/buchar/errors/B0092.md",
    "docs/languages/buchar/errors/B0093.md",
    "docs/languages/buchar/errors/B0094.md",
    "docs/languages/buchar/errors/B0095.md",
    "docs/languages/buchar/errors/B0096.md",
    "docs/languages/buchar/errors/B0097.md",
    "docs/languages/buchar/errors/B0098.md",
    "docs/languages/buchar/errors/B0099.md",
    "docs/languages/buchar/errors/B0100.md",
    "docs/languages/buchar/errors/B0101.md",
    "docs/languages/buchar/errors/B0102.md",
    "docs/languages/buchar/errors/B0103.md",
    "docs/languages/buchar/errors/B0104.md",
    "docs/languages/buchar/errors/B0105.md",
    "docs/languages/buchar/errors/B0106.md",
    "docs/languages/buchar/errors/B0107.md",
    "docs/languages/buchar/errors/B0108.md",
    "docs/languages/buchar/errors/B0109.md",
    "docs/languages/buchar/errors/B0110.md",
    "docs/languages/buchar/errors/B0111.md",
    "docs/languages/buchar/user/current_limits.md",
    "docs/languages/buchar/user/using_an_ai_agent.md",
    "docs/languages/buchar/overview/buchar_ai_guide.md",
    "docs/languages/buchar/by_example/01_hello_world/01_hello_world.md",
    "docs/languages/buchar/by_example/01_hello_world/02_formatted_output.md",
    "docs/languages/buchar/by_example/02_primitives/01_numbers.md",
    "docs/languages/buchar/by_example/02_primitives/02_bool_and_char.md",
    "docs/languages/buchar/by_example/02_primitives/03_complex.md",
    "docs/languages/buchar/by_example/03_bindings/01_let_and_var.md",
    "docs/languages/buchar/by_example/03_bindings/02_scope.md",
    "docs/languages/buchar/by_example/03_bindings/03_ref.md",
    "docs/languages/buchar/by_example/04_custom_types/01_records.md",
    "docs/languages/buchar/by_example/04_custom_types/02_enums.md",
    "docs/languages/buchar/by_example/04_custom_types/03_variants.md",
    "docs/languages/buchar/by_example/05_conversions/01_numeric.md",
    "docs/languages/buchar/by_example/05_conversions/02_strings.md",
    "docs/languages/buchar/by_example/05_conversions/03_collections.md",
    "docs/languages/buchar/by_example/06_flow_of_control/01_if_and_while.md",
    "docs/languages/buchar/by_example/06_flow_of_control/02_for_loops.md",
    "docs/languages/buchar/by_example/06_flow_of_control/03_match.md",
    "docs/languages/buchar/by_example/07_functions/01_defining_functions.md",
    "docs/languages/buchar/by_example/07_functions/02_ref_and_own.md",
    "docs/languages/buchar/by_example/07_functions/03_function_values.md",
    "docs/languages/buchar/by_example/08_strings/01_building_strings.md",
    "docs/languages/buchar/by_example/08_strings/02_slicing_and_searching.md",
    "docs/languages/buchar/by_example/09_collections/01_arrays_and_views.md",
    "docs/languages/buchar/by_example/09_collections/02_lists_and_sets.md",
    "docs/languages/buchar/by_example/09_collections/03_assoc.md",
    "docs/languages/buchar/by_example/10_vectors_and_matrices/01_vectors.md",
    "docs/languages/buchar/by_example/10_vectors_and_matrices/02_matrices.md",
    "docs/languages/buchar/by_example/10_vectors_and_matrices/03_in_place.md",
    "docs/languages/buchar/by_example/11_units_and_dimensions/01_quantities.md",
    "docs/languages/buchar/by_example/11_units_and_dimensions/02_dimensions.md",
    "docs/languages/buchar/by_example/12_symbolic_computation/01_derivatives.md",
    "docs/languages/buchar/by_example/12_symbolic_computation/02_integrals_and_roots.md",
    "docs/languages/buchar/by_example/12_symbolic_computation/03_derive_recipes.md",
    "docs/languages/buchar/by_example/13_linear_systems/01_dense_solve.md",
    "docs/languages/buchar/by_example/13_linear_systems/02_sparse_matrices.md",
    "docs/languages/buchar/by_example/13_linear_systems/03_iterative_solvers.md",
    "docs/languages/buchar/by_example/13_linear_systems/04_solve_while_compiling.md",
    "docs/languages/buchar/by_example/14_finite_differences/01_boundary_value_problem.md",
    "docs/languages/buchar/by_example/14_finite_differences/02_newton.md",
    "docs/languages/buchar/by_example/15_modules/01_importing_modules.md",
    "docs/languages/buchar/by_example/15_modules/02_your_own_module.md",
    "docs/languages/buchar/by_example/16_status_values/01_returning_a_status.md",
    "docs/languages/buchar/by_example/16_status_values/02_value_or_message.md",
    "docs/languages/buchar/by_example/16_status_values/03_solver_status.md",
    "docs/languages/buchar/by_example/17_files_and_data/01_numbers_as_text.md",
    "docs/languages/buchar/by_example/17_files_and_data/02_rows_of_text.md",
    "docs/languages/buchar/by_example/17_files_and_data/03_binary_data.md",
    "docs/languages/buchar/by_example/18_plotting/01_first_plot.md",
    "docs/languages/buchar/by_example/18_plotting/02_ranges_and_formats.md",
    "docs/languages/buchar/by_example/19_outside_world/01_arguments.md",
    "docs/languages/buchar/by_example/19_outside_world/02_standard_input.md",
    "docs/languages/buchar/by_example/20_the_buchar_tool/01_compile_and_run.md",
    "docs/languages/buchar/reference/units_and_dimensions.md",
    "docs/languages/buchar/reference/builtins.md",
    "docs/languages/buchar/reference/linear_algebra.md",
    "docs/languages/buchar/reference/finite_differences.md",
    "docs/languages/buchar/reference/finite_volume_elements.md",
    "docs/languages/buchar/buchar_style_contract.md",
    "docs/cli/buchar.md",
    "docs/cli/licence.md",
    "docs/editors/installed_editor_support.md",
    "docs/legal/compiler-output.md",
    "docs/howto/enable_external_direct_solvers.md",
    "docs/technology/front_end.md",
    "docs/technology/semantics_and_bir.md",
    "docs/technology/llvm_back_end.md",
    "docs/technology/jit.md",
    "docs/languages/buchar/examples/basic/01_hello.md",
    "docs/languages/buchar/examples/basic/02_read_and_answer.md",
    "docs/languages/buchar/examples/basic/03_machin_pi.md",
    "docs/languages/buchar/examples/basic/04_records_and_enums.md",
    "docs/languages/buchar/examples/basic/05_collections_tour.md",
    "docs/languages/buchar/examples/basic/06_match_and_variants.md",
    "docs/languages/buchar/examples/basic/07_functions_and_refs.md",
    "docs/languages/buchar/examples/basic/08_modules.md",
    "docs/languages/buchar/examples/physics/01_units_tour.md",
    "docs/languages/buchar/examples/physics/02_dimension_safety.md",
    "docs/languages/buchar/examples/physics/03_si_to_cgs.md",
    "docs/languages/buchar/examples/physics/04_projectile.md",
    "docs/languages/buchar/examples/physics/05_orbital_period.md",
    "docs/languages/buchar/examples/physics/06_rc_circuit.md",
    "docs/languages/buchar/examples/physics/07_blackbody.md",
    "docs/languages/buchar/examples/physics/08_beam_deflection.md",
    "docs/languages/buchar/examples/physics/09_mars_climate_orbiter.md",
    "docs/languages/buchar/examples/math/01_newton_raphson.md",
    "docs/languages/buchar/examples/math/02_quadrature_compare.md",
    "docs/languages/buchar/examples/math/03_dense_solve.md",
    "docs/languages/buchar/examples/math/04_sparse_laplacian_cg.md",
    "docs/languages/buchar/examples/math/05_direct_factor_reuse.md",
    "docs/languages/buchar/examples/symbolic/01_differentiate.md",
    "docs/languages/buchar/examples/symbolic/02_taylor_series.md",
    "docs/languages/buchar/examples/symbolic/03_legendre_recurrence.md",
    "docs/languages/buchar/examples/symbolic/04_solve_and_substitute.md",
    "docs/languages/buchar/examples/symbolic/05_integrate.md",
    "docs/languages/buchar/examples/symbolic/06_compile_time_table.md",
    "docs/languages/buchar/examples/symbolic/07_newton_raphson_symbolic.md",
    "docs/languages/buchar/examples/symbolic/08_quadrature_compare_symbolic.md",
    "docs/languages/buchar/examples/symbolic/09_resistor_networks.md",
    "docs/languages/buchar/examples/data/01_text_table.md",
    "docs/languages/buchar/examples/data/02_binary_roundtrip.md",
    "docs/languages/buchar/examples/data/03_record_stream.md",
    "docs/languages/buchar/examples/data/04_text_rows.md",
    "docs/languages/buchar/examples/data/05_plot_a_solution.md",
    "docs/languages/buchar/examples/pde/01_fdm_linear_static_solver.md",
    "docs/languages/buchar/examples/pde/02_fdm_nonlinear_static_solver.md",
    "docs/languages/buchar/examples/pde/03_fdm_coupled_fields.md",
    "docs/languages/buchar/examples/pde/04_fdm_internal_interface.md",
    "docs/languages/buchar/examples/pde/05_fdm_parabolic_evolution.md",
    "docs/languages/buchar/examples/pde/06_fdm_wave_energy.md",
    "docs/languages/buchar/examples/pde/07_fdm_nonlinear_wave.md",
    "docs/languages/buchar/examples/pde/08_fdm_absorbing_layers.md",
    "docs/languages/buchar/examples/pde/09_fdm_globalization.md",
    "docs/languages/buchar/examples/pde/10_fdm_evolution_film.md",
    "docs/languages/buchar/examples/pde/11_fdm_evolution_served.md",
    "docs/languages/buchar/examples/pde/12_fve_layered_contact.md",
    "docs/languages/buchar/examples/pde/13_fve_two_temperature.md",
    "docs/languages/buchar/benchmarks/cross_language/method.md",
    "docs/languages/buchar/benchmarks/cross_language/chudnovsky.md",
    "docs/languages/buchar/benchmarks/cross_language/dijkstra.md",
    "docs/languages/buchar/benchmarks/cross_language/heat2d.md",
    "docs/languages/buchar/benchmarks/cross_language/interpreter.md",
    "docs/languages/buchar/benchmarks/cross_language/knucleotide.md",
    "docs/languages/buchar/benchmarks/cross_language/lu.md",
    "docs/languages/buchar/benchmarks/cross_language/mandelbrot.md",
    "docs/languages/buchar/benchmarks/cross_language/matmul.md",
    "docs/languages/buchar/benchmarks/cross_language/nbody.md",
    "docs/languages/buchar/benchmarks/cross_language/spectralnorm.md",
    "docs/languages/buchar/benchmarks/cross_language/symbolic_jacobian.md",
    "docs/languages/buchar/benchmarks/buchar/method.md",
    "docs/languages/buchar/benchmarks/buchar/linear_solve.md",
)

# DG-WEB-1-M: every example page ships for one reason, stated once.
_EXAMPLE_PAGE_REASON = (
    "DG-INSTALL-1-H as amended 2026-10-01: the example's purpose, source, "
    "console and figures beside the reading copy it describes; generated "
    "from a master under docs/languages/buchar/authoring/examples/"
)

# DG-WEB-11-A: every page of BUCHAR by Example ships for one reason, stated once.
_BOOK_PAGE_REASON = (
    "DG-INSTALL-1-H as amended 2026-10-15: one concept as one whole program "
    "and the output the harness compared it with, in the book's chapter "
    "order; generated from a master under "
    "docs/languages/buchar/authoring/by_example/"
)

# DOCS/WEB-13: every error page ships for one reason, stated once.
_ERROR_PAGE_REASON = (
    "DG-INSTALL-1-H as amended 2026-10-16: the page a diagnostic code names - "
    "a refused program, the message quoted from its golden, why, and the "
    "repair - and what `buchar explain` prints; generated from a master under "
    "docs/languages/buchar/authoring/errors/"
)

# DG-WEB-3-A: every benchmark page of a set ships for one reason, stated once.
_BENCHMARK_PAGE_REASON = (
    "DG-INSTALL-1-H as amended 2026-10-12: how fast BUCHAR runs a program "
    "C++ and Python also run, measured on one machine and shown with the "
    "record that produced it; generated from a master under "
    "docs/languages/buchar/authoring/benchmarks/"
)
_BUCHAR_BENCHMARK_PAGE_REASON = (
    "DG-INSTALL-1-H as amended 2026-10-12, for DOCS/WEB-4's second set: which "
    "of BUCHAR's own solvers and backends answers fastest and most "
    "accurately, measured on one machine and shown with the record that "
    "produced it; generated from a master under "
    "docs/languages/buchar/authoring/benchmarks/"
)

REASON = {
    "docs/languages/buchar/user/getting_started.md":
        "the first page a physicist opens, and a Start-menu target",
    "docs/languages/buchar/user/coming_from_python_matlab_fortran.md":
        "the audience arrives from one of those three",
    "docs/languages/buchar/user/symbolic_workflows.md":
        "the symbolic surface is the language's distinguishing feature",
    "docs/languages/buchar/user/performance.md":
        "a physicist's first question after correctness",
    "docs/languages/buchar/user/diagnostics_and_pitfalls.md":
        "what to do when the compiler refuses a program, and the index of "
        "the error pages, rendered from the diagnostic registry",
    "docs/languages/buchar/user/current_limits.md":
        "what the release does not do; every site claim is checked against it",
    "docs/languages/buchar/user/using_an_ai_agent.md":
        "DOCS/WEB-9: how to give an agent the for-ai files the image already "
        "carries, with the AGENTS.md template shown as it ships; a file set "
        "nobody is told how to use is not an offer",
    "docs/languages/buchar/overview/buchar_ai_guide.md":
        "the language guide; generated, and half the corpus by line count",
    "docs/languages/buchar/reference/units_and_dimensions.md":
        "reference for the type system a physicist came for",
    "docs/languages/buchar/reference/builtins.md":
        "reference for the callable surface",
    "docs/languages/buchar/reference/linear_algebra.md":
        "reference for the solver surface",
    "docs/languages/buchar/reference/finite_differences.md":
        "reference for the PDE surface",
    "docs/languages/buchar/reference/finite_volume_elements.md":
        "reference for the conservative-diffusion half of the PDE surface",
    "docs/languages/buchar/buchar_style_contract.md":
        "how to write BUCHAR that reads like BUCHAR",
    "docs/cli/buchar.md":
        "the shipped CLI's own reference; it documents all six commands, "
        "which is why the bucle-flavoured deep pages do not ship",
    "docs/cli/licence.md":
        "the command that answers the licence position",
    "docs/editors/installed_editor_support.md":
        "DG-INSTALL-1-J as amended 2026-09-27. The image carries six editor "
        "integrations and only the VSIX installs itself; the rest are copied "
        "into an editor's own configuration, and this page is where each one "
        "goes. Shipping adapters without it would repeat what "
        "DG-INSTALL-1-E refused - a capability nobody can reach. It is the "
        "installation-facing half of docs/editors/buchar.md, split by "
        "audience exactly as enable_external_direct_solvers.md was: that "
        "page builds each package from source and names src/scripts/ nine "
        "times, which check_shipped_commands.py refuses and should",
    "docs/legal/compiler-output.md":
        "DG-LICENCE-F's reasoning behind the compiled-program notice",
    "docs/howto/enable_external_direct_solvers.md":
        "DG-INSTALL-1-E's E1: a how-to nobody can read is not a route. Its "
        "Part 3, the pack build, was split out - a physicist installing a "
        "compiler does not build LLVM to get a sparse solver",
    # DG-WEB-6-A: how the compiler is built, for a reader outside the
    # repository; the site's Technology and For-teachers pages cite them.
    "docs/technology/front_end.md":
        "how one grammar becomes two parsers that agree, and how the "
        "syntax tree is built",
    "docs/technology/semantics_and_bir.md":
        "how a program is checked and lowered to BIR, the compiler's own "
        "internal representation",
    "docs/technology/llvm_back_end.md":
        "how BIR becomes an optimised, self-contained Windows executable",
    "docs/technology/jit.md":
        "how a program runs in memory without an executable",
    **{page: _EXAMPLE_PAGE_REASON for page in RENDERED_PAGES
       if page.startswith("docs/languages/buchar/examples/")},
    **{page: _ERROR_PAGE_REASON for page in RENDERED_PAGES
       if page.startswith("docs/languages/buchar/errors/")},
    **{page: _BOOK_PAGE_REASON for page in RENDERED_PAGES
       if page.startswith("docs/languages/buchar/by_example/")},
    **{page: _BENCHMARK_PAGE_REASON for page in RENDERED_PAGES
       if page.startswith("docs/languages/buchar/benchmarks/cross_language/")},
    **{page: _BUCHAR_BENCHMARK_PAGE_REASON for page in RENDERED_PAGES
       if page.startswith("docs/languages/buchar/benchmarks/buchar/")},
}


# --- The examples reading copy ----------------------------------------------
#
# Examples ship as BUCHAR source, not as rendered pages: they are copied into a
# working directory and compiled. `examples/buchar/README.md` is deliberately
# NOT in the set - DG-INSTALL-1-H excludes it because it describes the
# PASCALLI, BUBAS and test trees the image does not carry - so a link to it
# from a shipped page is an out-of-set link the closure check must report.

EXAMPLE_ROOT = "examples/buchar"

EXAMPLE_BUNDLES = ("basic", "physics", "math", "symbolic", "data", "pde")

# --- The bglab documentation set (CLI/BUCLE-LAB-5, DG-BUCLE-LAB-5-A) --------
#
# DG-BUCLE-LAB-2-A as amended 2026-11-01 makes bglab a product of its own, so
# its pages left the set above: the BUCHAR image no longer carries the tool
# they describe. They form a second set, rendered with its own index and
# navigation into the bglab image and into the web export's bglab/ subtree.
# Order is the order a reader meets them.

BGLAB_PAGES = (
    "docs/bglab/user/getting_started.md",
    "docs/howto/learn_grammars_with_bglab.md",
    "docs/bglab/user/grammar_patterns.md",
    "docs/bglab/starters/01_arithmetic.md",
    "docs/bglab/starters/02_statements.md",
    "docs/bglab/starters/03_json.md",
    "docs/bglab/starters/04_left_factoring.md",
    "docs/bglab/starters/05_syntax_only.md",
    "docs/bglab/starters/06_dangling_else.md",
    "docs/bglab/starters/07_own_lexer.md",
    "docs/bglab/starters/08_tree_contract.md",
    "docs/bglab/starters/09_identifier_or_call.md",
    "docs/bglab/starters/10_tiny_imperative.md",
    "docs/bglab/reference/grammar_language.md",
    "docs/bglab/reference/tree_instructions.md",
    "docs/bglab/user/when_bglab_refuses.md",
    "docs/cli/bglab.md",
    "docs/bglab/technology/from_grammar_to_compiler.md",
)

# DG-BGLAB-1-B: every starter's page ships for one reason, stated once.
_STARTER_PAGE_REASON = (
    "DG-BGLAB-1-B: one starter's purpose, grammar, program and what bglab "
    "draws from them, beside the folder the image carries; generated from a "
    "master under docs/bglab/authoring/starters/"
)

BGLAB_REASON = {
    "docs/bglab/user/getting_started.md":
        "DG-BGLAB-1-A: the first page a teacher opens - what bglab is, what "
        "the installation holds, a first tree, and the editor - and a "
        "Start-menu target",
    "docs/howto/learn_grammars_with_bglab.md":
        "DG-BUCLE-LAB-2-B: the teaching guide - a first grammar, the "
        "instructions that build a tree, reading it - and the index of the "
        "starter grammars the image carries. A tool shipped without it is "
        "the capability nobody can reach that DG-INSTALL-1-E refused",
    "docs/bglab/user/grammar_patterns.md":
        "DG-BGLAB-1-A: the shapes a grammar takes again and again - optional "
        "parts, lists, explicit empty branches, several errors in one run, "
        "included files, lines - each a grammar and what bglab makes of it",
    "docs/bglab/reference/grammar_language.md":
        "DG-BGLAB-1-A: every element a grammar may hold, and the token names "
        "a tree shows; the internal grammar reference describes the parser, "
        "not what a grammar's author writes",
    "docs/bglab/reference/tree_instructions.md":
        "DG-BGLAB-1-A: every instruction a snippet may hold, with the "
        "registers and the stack they work on",
    "docs/bglab/user/when_bglab_refuses.md":
        "DG-BGLAB-1-A: every refusal by exit code, the message as bglab "
        "prints it, and the repair - the page a student opens first",
    "docs/cli/bglab.md":
        "the command reference of the tool the bglab image carries: every "
        "view, option and exit code",
    "docs/bglab/technology/from_grammar_to_compiler.md":
        "DG-BGLAB-1-A: where bglab sits in a compiler that is built from the "
        "same grammar language, for the reader who asks what comes after the "
        "tree",
    **{page: _STARTER_PAGE_REASON for page in BGLAB_PAGES
       if page.startswith("docs/bglab/starters/")},
}

# Each product's documentation set, by the product names
# tests/packaging/install_set.py uses.
PRODUCTS = ("buchar", "bglab")


NOT_SHIPPED = (
    "examples/buchar/README.md",
    "examples/bglab/README.md",
)

# DG-BUCLE-LAB-2-B: bglab's starter grammars, each a directory of grammars, a
# program and its results, shipped whole as the BUCHAR examples are. Their
# README names the repository's checker and is not shipped; the guide is
# their index in the image.
BGLAB_STARTER_ROOT = "examples/bglab"

BGLAB_STARTERS = ("01_arithmetic", "02_statements", "03_json",
                  "04_left_factoring", "05_syntax_only", "06_dangling_else",
                  "07_own_lexer", "08_tree_contract", "09_identifier_or_call",
                  "10_tiny_imperative")


# --- Benchmark figures --------------------------------------------------------
#
# DG-WEB-3-A. `benchmarks/` does not ship, so a benchmark page's figure has no
# shipped directory to be linked in, as an example page's has. The renderer
# copies each figure a page shows from the content `benchmarks/
# generate_content.py` drew into the rendered tree beside that page, and
# `check_release_current.py` compares the exported copies with the tree. Both
# read the one rule below.

BENCHMARK_ROOT = "benchmarks"
BENCHMARK_SETS = ("cross_language", "buchar")
BENCHMARK_PAGES = "languages/buchar/benchmarks"


def benchmark_figure_destination(key: str) -> str | None:
    """Where the rendered tree carries a benchmark figure, or None.

    `benchmarks/<set>/<name>/content/<file>.svg` renders to
    `languages/buchar/benchmarks/<set>/<name>/<file>.svg`, a folder beside
    the page `<set>/<name>.html`, relative to the documentation root.
    """
    parts = key.split("/")
    if (len(parts) != 5 or parts[0] != BENCHMARK_ROOT
            or parts[1] not in BENCHMARK_SETS or parts[3] != "content"
            or not parts[4].endswith(".svg")):
        return None
    return f"{BENCHMARK_PAGES}/{parts[1]}/{parts[2]}/{parts[4]}"


# --- Licences ---------------------------------------------------------------
#
# The eleven licence and notice files are staged by `bucle_licence_set` in
# CMakeLists.txt and verified by tests/runtime/check_license_notices.py. That
# list is deliberately NOT restated here: CMake is its authority, it is already
# checked, and a second copy in this module would be the exact defect
# DG-HELP-1-J exists to remove. They are plain text in the `licenses`
# component and are never rendered.


def repo_root() -> Path:
    """The repository root, resolved from this file's location."""
    return ROOT


def rendered_pages() -> list[Path]:
    """Absolute paths of the pages the renderer turns into HTML."""
    return [ROOT / p for p in RENDERED_PAGES]


def rendered_page_keys(product: str = "buchar") -> list[str]:
    """Repository-relative POSIX paths of one product's rendered pages."""
    if product == "bglab":
        return list(BGLAB_PAGES)
    if product != "buchar":
        raise KeyError(product)
    return list(RENDERED_PAGES)


def all_page_keys() -> list[str]:
    """Every page either product ships, for checks that hold of any page."""
    return [key for product in PRODUCTS
            for key in rendered_page_keys(product)]


def reason(key: str) -> str:
    """Why a page is in its set, whichever set that is."""
    return REASON[key] if key in REASON else BGLAB_REASON[key]


def is_shipped_page(path: Path) -> bool:
    """True when `path` is one of the rendered pages of either product."""
    try:
        key = path.resolve().relative_to(ROOT).as_posix()
    except ValueError:
        return False
    return key in set(all_page_keys())


def example_sources() -> list[Path]:
    """Absolute paths of the BUCHAR sources shipped as the reading copy."""
    root = ROOT / EXAMPLE_ROOT
    found: list[Path] = []
    for bundle in EXAMPLE_BUNDLES:
        found.extend(sorted((root / bundle).rglob("*.bu")))
    return found


def example_root(product: str = "buchar") -> str:
    """The repository folder a product's examples ship from."""
    return BGLAB_STARTER_ROOT if product == "bglab" else EXAMPLE_ROOT


def example_bundles(product: str = "buchar") -> tuple[str, ...]:
    """The example directories a product ships whole."""
    return BGLAB_STARTERS if product == "bglab" else EXAMPLE_BUNDLES


def example_files(product: str = "buchar") -> list[Path]:
    """Every file the examples component ships: whole bundle directories.

    A page may link an example's results as well as its source - an example
    page embeds its figures - and the image carries both, because
    `install_set.py` installs each bundle as a directory. For bglab the
    bundles are the starter grammars.
    """
    root = ROOT / example_root(product)
    found: list[Path] = []
    for bundle in example_bundles(product):
        found.extend(sorted(p for p in (root / bundle).rglob("*") if p.is_file()))
    return found


def missing() -> list[str]:
    """Set members that are not present in the tree.

    A page named by the gate and absent from the tree is a defect in one of the
    two, and every consumer wants to know before it starts work rather than
    part-way through it.
    """
    absent = [p for p in all_page_keys() if not (ROOT / p).is_file()]
    for product in PRODUCTS:
        for bundle in example_bundles(product):
            if not (ROOT / example_root(product) / bundle).is_dir():
                absent.append(f"{example_root(product)}/{bundle}")
    return absent


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--list", action="store_true",
                        help="print the set, one path per line")
    parser.add_argument("--what", choices=("pages", "examples", "all"),
                        default="pages",
                        help="which part of the set to print (default: pages)")
    parser.add_argument("--reasons", action="store_true",
                        help="print each page with why it is in the set")
    parser.add_argument("--product", choices=PRODUCTS, default="buchar",
                        help="which product's set --list and --reasons "
                             "describe (default buchar)")
    args = parser.parse_args()

    absent = missing()
    if absent:
        for path in absent:
            print(f"ERROR: shipped set names '{path}', which is not in the tree")
        return 1

    if args.reasons:
        for key in rendered_page_keys(args.product):
            print(f"{key}\n    {reason(key)}")
        return 0

    if args.list:
        if args.what in ("pages", "all"):
            for key in rendered_page_keys(args.product):
                print(key)
        if args.what in ("examples", "all"):
            if args.product == "bglab":
                for path in example_files("bglab"):
                    print(path.relative_to(ROOT).as_posix())
            else:
                for path in example_sources():
                    print(path.relative_to(ROOT).as_posix())
        return 0

    for product in PRODUCTS:
        keys = rendered_page_keys(product)
        lines = sum(len((ROOT / p).read_text(encoding="utf-8").splitlines())
                    for p in keys)
        print(f"{product}: {len(keys)} rendered pages, {lines} lines")
    print(f"{len(example_sources())} example sources "
          f"in {len(EXAMPLE_BUNDLES)} bundles")
    print(f"{len(example_files('bglab'))} starter files "
          f"in {len(BGLAB_STARTERS)} starters")
    return 0


if __name__ == "__main__":
    sys.exit(main())
