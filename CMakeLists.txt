cmake_minimum_required(VERSION 3.20)
project(BUCHAR LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)

# ---- Common flags (exceptions) ----
if(MSVC)
  set(EXC_FLAG /EHsc)
else()
  set(EXC_FLAG -fexceptions)
endif()

set(SHARED_INC ${CMAKE_CURRENT_SOURCE_DIR}/Source/!Shared)

# ---- Shared libraries (compiled ONCE per config) ----
# Syntax
add_library(syntax STATIC
  Source/!Shared/Syntax/syntax_parser.cpp
)
target_include_directories(syntax PUBLIC ${SHARED_INC})
target_compile_options(syntax PUBLIC ${EXC_FLAG})

# AST core (factory + basic nodes)
add_library(ast_core STATIC
  Source/!Shared/AST/ast_node_factory.cpp
  Source/!Shared/AST/ast_kernel.cpp
  Source/!Shared/AST/ast_arithmetic.cpp
  Source/!Shared/AST/ast_node_print.cpp
)
target_include_directories(ast_core PUBLIC ${SHARED_INC})
target_compile_options(ast_core PUBLIC ${EXC_FLAG})

# AST engine (assembler + computer) depends on core
add_library(ast_engine STATIC
  Source/!Shared/AST/ast_assembler_engine.cpp
  Source/!Shared/AST/ast_computer.cpp
)
target_include_directories(ast_engine PUBLIC ${SHARED_INC})
target_compile_options(ast_engine PUBLIC ${EXC_FLAG})
target_link_libraries(ast_engine PUBLIC ast_core)

# ---- Executables (link, don't recompile shared units) ----
add_executable(bucharx
  Source/BucharSyntaxChecker/code_checker.cpp
  Source/BucharSyntaxChecker/bucharx.cpp
)
target_link_libraries(bucharx PRIVATE syntax)

add_executable(bucharp
  Source/BucharASTParser/code_parser.cpp
  Source/BucharASTParser/bucharp.cpp
)
target_link_libraries(bucharp PRIVATE syntax ast_engine)

add_executable(demo_ast_factory
  Source/Demos/demo_ast_factory.cpp
)
target_link_libraries(demo_ast_factory PRIVATE ast_core)

add_executable(demo_ast_engine
  Source/Demos/demo_ast_engine.cpp
)
target_link_libraries(demo_ast_engine PRIVATE ast_engine)

add_executable(demo_ast_setnode
  Source/Demos/demo_ast_setnode.cpp
)
target_link_libraries(demo_ast_setnode PRIVATE ast_engine)

add_executable(demo_ast_setfield
  Source/Demos/demo_ast_setfield.cpp
)
target_link_libraries(demo_ast_setfield PRIVATE ast_engine)

add_executable(demo_ast_step_by_step
  Source/Demos/demo_ast_step_by_step.cpp
)
target_link_libraries(demo_ast_step_by_step PRIVATE ast_engine)

add_executable(demo_ast_placeholders
  Source/Demos/demo_ast_placeholders.cpp
)
target_link_libraries(demo_ast_placeholders PRIVATE ast_engine)

add_executable(demo_ast_print
  Source/Demos/demo_ast_print.cpp
)
target_link_libraries(demo_ast_print PRIVATE ast_engine)
