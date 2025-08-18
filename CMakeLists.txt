cmake_minimum_required(VERSION 3.20)
project(BUCHAR LANGUAGES CXX)
set(CMAKE_CXX_STANDARD 17)

# ---- Common flags (exceptions) ----
if(MSVC)
  set(EXC_FLAG /EHsc)
else()
  set(EXC_FLAG -fexceptions)
endif()

set(SHARED_INC ${CMAKE_CURRENT_SOURCE_DIR}/source/core)

# ---- Shared libraries (compiled ONCE per config) ----
# syntax
add_library(syntax STATIC
  source/core/syntax/syntax_specs.cpp
  source/core/syntax/syntax_parser.cpp  
)
target_include_directories(syntax PUBLIC ${SHARED_INC})
target_compile_options(syntax PUBLIC ${EXC_FLAG})

# AST core (factory + basic nodes)
add_library(ast_core STATIC
  source/core/AST/ast_node_factory.cpp
  source/core/AST/ast_kernel.cpp
  source/core/AST/ast_arithmetic.cpp
  source/core/AST/ast_node_print.cpp
)
target_include_directories(ast_core PUBLIC ${SHARED_INC})
target_compile_options(ast_core PUBLIC ${EXC_FLAG})

# AST engine (assembler + computer) depends on core
add_library(ast_engine STATIC
  source/core/AST/ast_assembler_engine.cpp
  source/core/AST/ast_computer.cpp
)
target_include_directories(ast_engine PUBLIC ${SHARED_INC})
target_compile_options(ast_engine PUBLIC ${EXC_FLAG})
target_link_libraries(ast_engine PUBLIC ast_core)

# Lexer engine (datamodel + config + core engine)
add_library(lexer STATIC
  source/core/lexer/lexer_config.cpp
  source/core/lexer/lexer_engine.cpp
  source/core/lexer/lexer_kernel.cpp
  source/core/lexer/lexer_source_stack.cpp
)
target_include_directories(lexer PUBLIC ${SHARED_INC})
target_compile_options(lexer PUBLIC ${EXC_FLAG})

# ---- BUCHAR Executables (link, don't recompile shared units) ----
add_executable(bucharx
  source/buchar_syntax_checker/code_checker.cpp
  source/buchar_syntax_checker/bucharx.cpp
)
target_link_libraries(bucharx PRIVATE lexer syntax)

add_executable(bucharp
  source/buchar_AST_parser/code_parser.cpp
  source/buchar_AST_parser/bucharp.cpp
)
target_link_libraries(bucharp PRIVATE lexer syntax ast_engine)

# ---- DEMO Executables (link, don't recompile shared units) ----
add_executable(demo_ast_factory
  source/demos/AST/demo_ast_factory.cpp
)
target_link_libraries(demo_ast_factory PRIVATE ast_core)

add_executable(demo_ast_engine
  source/demos/AST/demo_ast_engine.cpp
)
target_link_libraries(demo_ast_engine PRIVATE ast_engine)

add_executable(demo_ast_setnode
  source/demos/AST/demo_ast_setnode.cpp
)
target_link_libraries(demo_ast_setnode PRIVATE ast_engine)

add_executable(demo_ast_setfield
  source/demos/AST/demo_ast_setfield.cpp
)
target_link_libraries(demo_ast_setfield PRIVATE ast_engine)

add_executable(demo_ast_step_by_step
  source/demos/AST/demo_ast_step_by_step.cpp
)
target_link_libraries(demo_ast_step_by_step PRIVATE ast_engine)

add_executable(demo_ast_placeholders
  source/demos/AST/demo_ast_placeholders.cpp
)
target_link_libraries(demo_ast_placeholders PRIVATE ast_engine)

add_executable(demo_ast_print
  source/demos/AST/demo_ast_print.cpp
)
target_link_libraries(demo_ast_print PRIVATE ast_engine)

add_executable(demo_lexer_text
  source/demos/lexer/demo_lexer_text.cpp
)
target_link_libraries(demo_lexer_text PRIVATE lexer)

add_executable(demo_lexer_syntax
  source/demos/lexer/demo_lexer_syntax.cpp
)
target_link_libraries(demo_lexer_syntax PRIVATE lexer)
